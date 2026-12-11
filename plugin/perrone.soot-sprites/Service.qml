import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import "WalkData.js" as WalkData

// Living wallpaper. One static layer holds the floor plate (the artwork with
// the strolling sprites and their shadows removed; everything that stays put is
// baked in), and a transparent layer above it animates the walkers. Splitting
// them keeps the big plate out of the per-frame redraw.
Item {
  id: root

  property var shell: null

  readonly property string home: Quickshell.env("HOME")
  readonly property string stateDir: home + "/.local/state/omarchy/current"
  readonly property string backgroundLink: stateDir + "/background"
  readonly property bool active: currentBackground.endsWith("soot-sprites-live.jpg")
  property string currentBackground: ""
  property real clock: 0

  readonly property bool covered: {
    var list = Hyprland.toplevels.values
    for (var i = 0; i < list.length; i++) {
      var ipc = list[i].lastIpcObject
      if (!ipc || (Number(ipc.fullscreen) & 2) === 0 || !ipc.at || !ipc.size) continue
      for (var j = 0; j < Quickshell.screens.length; j++) {
        var monitor = Hyprland.monitorFor(Quickshell.screens[j])
        var mi = monitor ? monitor.lastIpcObject : null
        if (!mi) continue
        if (ipc.at[0] <= mi.x + 1 && ipc.at[1] <= mi.y + 1
            && ipc.at[0] + ipc.size[0] >= mi.x + Quickshell.screens[j].width - 1
            && ipc.at[1] + ipc.size[1] >= mi.y + Quickshell.screens[j].height - 1)
          return true
      }
    }
    return false
  }

  function refreshBackground() {
    if (!backgroundProbe.running) backgroundProbe.running = true
  }

  Component.onCompleted: refreshBackground()

  Timer {
    interval: 200
    repeat: true
    running: root.active && !root.covered
    onTriggered: root.clock += interval / 1000.0
  }

  Process {
    id: backgroundProbe
    command: ["readlink", "-f", root.backgroundLink]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.currentBackground = String(text).trim()
    }
  }

  Process {
    id: backgroundWatch
    command: ["inotifywait", "-m", "-q",
              "-e", "create", "-e", "delete", "-e", "moved_to",
              "--format", "%f", root.stateDir]
    running: true
    stdout: SplitParser {
      onRead: data => {
        if (String(data).trim() === "background") root.refreshBackground()
      }
    }
  }

  // -------------------------------------------------------------- animated
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData

      screen: modelData
      visible: root.active
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.namespace: "perrone-soot-sprites"
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}

      readonly property real fit: Math.max(width / WalkData.image.w,
                                           height / WalkData.image.h)
      readonly property real originX: (width - WalkData.image.w * fit) / 2
      readonly property real originY: (height - WalkData.image.h * fit) / 2

      Repeater {
        model: WalkData.walkers

        Item {
          id: spr
          required property var modelData

          property real posX: modelData.x
          property bool walking: false
          property int dir: 1
          property real targetX: modelData.x
          property real nextAt: 1 + Math.random() * 12
          property real lean: 0

          readonly property real hop: walking
            ? Math.abs(Math.sin(root.clock * 7 + modelData.hopPhase)) * 3.5 : 0

          z: modelData.seedY

          x: originX + posX * fit
          y: originY + modelData.y * fit
          width: modelData.w * fit
          height: modelData.h * fit

          function clampX(v) {
            var lo = Math.max(6, modelData.x - 140)
            var hi = Math.min(WalkData.image.w - modelData.w - 6, modelData.x + 140)
            return Math.max(lo, Math.min(hi, v))
          }

          function walkStep(dt) {
            if (walking) {
              var nx = posX + dir * modelData.walkSpeed * dt
              if ((dir > 0 && nx >= targetX) || (dir < 0 && nx <= targetX)) {
                posX = targetX
                walking = false
                lean = 0
                nextAt = root.clock + modelData.restMin
                  + Math.random() * (modelData.restMax - modelData.restMin)
              } else {
                posX = nx
              }
            } else if (root.clock >= nextAt) {
              var d = Math.random() < 0.5 ? -1 : 1
              for (var attempt = 0; attempt < 3; attempt++) {
                var dist = modelData.walkMin
                  + Math.random() * (modelData.walkMax - modelData.walkMin)
                var t = clampX(posX + d * dist)
                if (Math.abs(t - posX) >= 20) {
                  targetX = t
                  dir = d
                  walking = true
                  lean = d * 2.2
                  break
                }
                d = -d
              }
            }
          }

          Connections {
            target: root
            function onClockChanged() { spr.walkStep(0.1) }
          }

          Image {
            source: Qt.resolvedUrl("assets/shadow.png")
            visible: modelData.bodyR > 3
            readonly property real sw: Math.max(36, modelData.bodyR * 3.1)
            readonly property real sh: Math.max(16, modelData.bodyR * 1.25)
            x: ((modelData.seedX - modelData.x) - sw / 2) * fit
            y: ((modelData.seedY + modelData.bodyR + 2 - modelData.y) - sh / 2) * fit
            width: sw * fit
            height: sh * fit
            opacity: spr.walking ? 0.30 : 0.38
          }

          Item {
            id: body
            x: 0
            y: -spr.hop * fit
            width: spr.width
            height: spr.height

            transform: [
              Scale {
                origin.x: (spr.modelData.seedX - spr.modelData.x) * fit
                origin.y: body.height
                xScale: spr.dir * (1 + (spr.walking ? 0.006 * Math.sin(root.clock * 7) : 0))
                yScale: 1 + (spr.walking ? 0.008 * Math.sin(root.clock * 7 + spr.modelData.hopPhase) : 0)
              },
              Rotation {
                origin.x: (spr.modelData.seedX - spr.modelData.x) * fit
                origin.y: body.height
                angle: spr.lean
              }
            ]

            Image {
              anchors.fill: parent
              source: Qt.resolvedUrl(spr.modelData.src)
              smooth: true
              cache: true
            }

            Repeater {
              model: spr.modelData.eyes

              Rectangle {
                required property var modelData

                x: modelData.x * fit
                y: modelData.y * fit
                width: modelData.w * fit
                height: modelData.h * fit
                radius: Math.min(width, height) / 2
                color: "#111113"
                visible: ((root.clock + spr.modelData.blinkPhase)
                          % spr.modelData.blinkPeriod) < 0.28
              }
            }
          }
        }
      }

      // Eyes of the sprites baked into the plate still blink, in place.
      Repeater {
        model: WalkData.staticEyes

        Rectangle {
          required property var modelData

          x: originX + modelData.x * fit
          y: originY + modelData.y * fit
          width: modelData.w * fit
          height: modelData.h * fit
          radius: Math.min(width, height) / 2
          color: "#111113"
          visible: ((root.clock + modelData.phase) % modelData.period) < 0.28
        }
      }
    }
  }
  // ---------------------------------------------------------------- plate
  // Declared first so it maps below the animated surface in the same layer.
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData

      screen: modelData
      visible: root.active
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.namespace: "perrone-soot-plate"
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}

      Image {
        anchors.fill: parent
        source: Qt.resolvedUrl("assets/plate.jpg")
        fillMode: Image.PreserveAspectCrop
        smooth: true
        cache: true
      }
    }
  }

}
