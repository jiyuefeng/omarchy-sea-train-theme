# Sea Train — 海原电车

A Spirited Away theme for [Omarchy](https://omarchy.org): deep sea teal, lantern gold, and the sea railway moving slowly across the desktop.

一个为 Omarchy 制作的《千与千寻》主题：深海青与灯笼金，海上列车在桌面上慢慢驶过。

![Sea Train desktop preview](preview.png)

[中文](#中文) · [English](#english)

---

## 中文

### 安装

```bash
omarchy theme install https://github.com/jiyuefeng/omarchy-sea-train-theme
```

安装时会自动应用。之后想切回来：

```bash
omarchy theme set sea-train
```

要求 Omarchy 4 (Quattro) 或更新版本。

### 包含

- `colors.toml`：终端（Alacritty、Kitty、Ghostty、Foot）、Neovim、VS Code、Helix、btop、Hyprland 边框、omarchy-shell、Qt 应用等配色都由它生成。
- `backgrounds/`：15 个背景，其中 3 个循环视频、12 张 1920×1080 剧照。
- 常规使用不需要跑脚本；想要可交互的煤球行走版，再执行一次 `./install.sh`（见下）。

### 动态壁纸

`01-sea-train-hd2.mp4` 是 7.0 秒的黄昏海面循环，`02-sea-train-day-slow.mp4` 是 11.6 秒的白天横移（放慢到 0.56×），`15-soot-live.mp4` 是 60 秒无缝循环：把 12 号里的煤球拆出来，20 只在地板上走来走去、随机眨眼，其余烘进底板；每只的运动周期和眨眼周期都整除 60 秒，所以接缝不跳。三者都由 OWE 播放：全屏窗口时自动暂停，电池下默认继续播放。03 来自 4020px 高清图；12–14 是吉卜力官方 1920 剧照；其余静图来自 1080p 正片。2160p HFR 源经对比确认是上采样，清晰度反而不如原生 1080p，所以没有采用。

```bash
owe pause      # 暂停
owe resume     # 继续
```

### 壁纸

| # | 名称 | 文件 |
| --- | --- | --- |
| 01 | 黄昏列车（视频） | `backgrounds/01-sea-train-hd2.mp4` |
| 02 | 白天横向列车（视频） | `backgrounds/02-sea-train-day-slow.mp4` |
| 03 | 车厢内 | `backgrounds/03-train-car.jpg` |
| 04 | 白龙夜 | `backgrounds/04-haku-night.jpg` |
| 05 | 绿色山坡 | `backgrounds/05-green-hill.jpg` |
| 06 | 云中白龙 | `backgrounds/06-sky-dragon.jpg` |
| 07 | 水上小屋 | `backgrounds/07-house-on-water.jpg` |
| 08 | 水下铁轨 | `backgrounds/08-tracks-underwater.jpg` |
| 09 | 黄昏列车（静帧） | `backgrounds/09-sea-train-dusk.jpg` |
| 10 | 白龙过海 | `backgrounds/10-haku-over-sea.jpg` |
| 11 | 白龙·红桥夜 | `backgrounds/11-haku-bridge-night.jpg` |
| 12 | 煤球精灵 | `backgrounds/12-soot-sprites.jpg` |
| 13 | 千寻·油屋外墙 | `backgrounds/13-chihiro-wall.jpg` |
| 14 | 千寻·水下 | `backgrounds/14-chihiro-underwater.jpg` |
| 15 | 煤球行走（视频，60s 循环） | `backgrounds/15-soot-live.mp4` |

12–14 使用吉卜力官网 frame 画廊的官方剧照；03 来自 4020px 高清图；其余静图来自 1080p 正片。来源：[ghibli.jp/works/chihiro/#frame](https://www.ghibli.jp/works/chihiro/#frame)。

![绿色山坡](backgrounds/05-green-hill.jpg)

用 `omarchy theme bg next` 可以按顺序切换。

### 煤球行走（可选 live 版）

视频版不需要安装任何东西。如果想要由 shell 实时驱动、可随时开关的版本（5 fps，约 5% 单核；全屏时暂停），执行：

```bash
./install.sh
```

它会把 `plugin/perrone.soot-sprites` 复制到 `~/.config/omarchy/plugins/`、启用并重启 shell。只有当前背景是 `12-soot-sprites.jpg` 时才会出现，用背景切换器切过去即可。关闭：`omarchy plugin disable perrone.soot-sprites`。

### 版权

配色、配置与脚本以 MIT 发布。所有《千与千寻》剧照与视频片段版权归 © 2001 Studio Ghibli / KADOKAWA / Nippon Television / Dentsu / Toho 所有，仅限个人、非商业使用。官方剧照来自 [吉卜力官网 frame 画廊](https://www.ghibli.jp/works/chihiro/#frame)，按其使用条款仅限个人欣赏。若你是版权方并希望移除其中的素材，请开一个 issue。若要重新分发这些画面，请先取得权利方许可。

---

## English

### Install

```bash
omarchy theme install https://github.com/jiyuefeng/omarchy-sea-train-theme
```

The installer applies the theme. To come back to it later:

```bash
omarchy theme set sea-train
```

Requires Omarchy 4 (Quattro) or newer.

### What's included

- `colors.toml` generates the colors for the terminals (Alacritty, Kitty, Ghostty, Foot), Neovim, VS Code, Helix, btop, Hyprland borders, the omarchy-shell surfaces, Qt apps, and the rest.
- `backgrounds/` holds 15 backgrounds: three looping videos and twelve 1920×1080 stills.
- Nothing to run for normal use; `./install.sh` is optional and adds the live, interactive soot-sprite overlay.

### Animated wallpapers

`01-sea-train-hd2.mp4` is a 7.0-second loop of the sea at dusk, `02-sea-train-day-slow.mp4` is an 11.6-second horizontal crossing slowed to 0.56×, and `15-soot-live.mp4` is a 60-second seamless loop of the soot sprites cut out of frame 12: twenty of them stroll and blink while the rest stay baked into the floor plate; every walk and blink cycle divides 60s, so the loop does not jump. All three play through OWE, which pauses video when a fullscreen window is shown and keeps playing on battery by default. 03 comes from a 4020px still; 12–14 are official 1920 Ghibli stills; the rest are 1080p film frames. The 2160p HFR source turned out to be an upscale that looked softer than native 1080p, so it is not used.

```bash
owe pause      # pause
owe resume     # resume
```

### Wallpapers

The full list is in the table above; `omarchy theme bg next` cycles through them in order. Frames 12–14 use official stills from the [Ghibli frame gallery](https://www.ghibli.jp/works/chihiro/#frame).

### Optional: the live soot overlay

The video needs nothing. For the shell-driven version (5 fps, about 5% of one core, pauses behind fullscreen windows), run:

```bash
./install.sh
```

It copies `plugin/perrone.soot-sprites` into `~/.config/omarchy/plugins/`, enables it and restarts the shell. It only appears while `12-soot-sprites.jpg` is the active background. Remove it with `omarchy plugin disable perrone.soot-sprites`.

### Credits and license

The palette, configuration and scripts are MIT licensed. Every Spirited Away still and clip is © 2001 Studio Ghibli / KADOKAWA / Nippon Television / Dentsu / Toho and is included for personal, non-commercial use only. The official stills come from the [Ghibli frame gallery](https://www.ghibli.jp/works/chihiro/#frame) and are used under its personal-use terms. If you are a rights holder and want an asset removed, please open an issue. Redistributing the film frames requires permission from the rights holders.
