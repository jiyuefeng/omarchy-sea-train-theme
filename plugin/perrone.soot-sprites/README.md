# Soot Sprites

Click-through overlay that lets the Susuwatari of the Sea Train theme stroll
around, blink and settle.

It activates on the user background `12-soot-sprites-live.jpg` (created by the
theme's `install.sh`), never on `12-soot-sprites.jpg` itself, because that one
plays the baked `loops/12-soot-sprites.mp4` video instead.

## How it is built

Two bottom-layer surfaces per screen:

1. **Plate** (`assets/plate.jpg`) — the artwork with the 20 walking sprites and
   their shadows removed by LaMa inpainting. Everything that stays put (other
   sprites, loose candy, painted shadows) is baked in. Static, so the
   compositor keeps its buffer.
2. **Animated layer** — transparent, draws only the walkers plus their
   procedural shadows, and the eyelids of the baked sprites.

The walkers own their state (position, direction, rest timer) and are stepped
by a 5 fps clock; blinks close the eyes for 0.28s every 3–9s. A fullscreen
window pauses the clock, and switching to any other wallpaper hides both
surfaces.

Performance matters on this machine: an idle desktop is ~0.8% of a core. This
overlay costs about **5% total** (shell + Hyprland combined) at 5 fps. Two
traps found on the way:

- QML `Behavior`/`NumberAnimation` on each sprite runs at 60 fps no matter what
  the timer does — 20 of them kept the whole shell at 20% CPU. Do not add them.
- A full-screen plate drawn in the animated surface is repainted every tick;
  keeping it in a separate static surface avoids that.

## Regenerating

Requires `~/.venvs/soot` (OpenCV contrib, scikit-image, onnxruntime) and the
LaMa model at `~/Work/soot-sprites/models/lama_2048.onnx`.

```bash
cd ~/Work/soot-sprites
# 1. watershed the artwork into individual sprites (walkers vs baked)
~/.venvs/soot/bin/python sprites.py \
  ~/.local/state/omarchy/current/theme/backgrounds/12-soot-sprites.jpg walk
# 2. inpaint the walkers + shadows out of the floor (about 2 minutes on CPU)
~/.venvs/soot/bin/python lama.py
# 3. package cutouts, plate and animation data into the plugin
~/.venvs/soot/bin/python build_walk_assets.py walk \
  ~/.config/omarchy/plugins/perrone.soot-sprites plate/plate-lama.jpg
omarchy restart shell     # service QML stays cached across reloadPlugins
```

Tuning lives in `WalkData.js` (`walkSpeed`, `restMin`/`restMax`,
`walkMin`/`walkMax`, `blinkPeriod`); the clock runs at 5 fps
(`Timer.interval` in `Service.qml`).

Disable with `omarchy plugin disable perrone.soot-sprites`.
