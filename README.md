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
- `backgrounds/`：14 张 1920×1080 静图；其中 01、02、12 各带一个同名循环视频，放在 `backgrounds/loops/`。
- 常规使用不需要跑脚本；想要可交互的煤球行走版，再执行一次 `./install.sh`（见下）。

### 动态壁纸

按 Omarchy 官方结构，视频不是独立的背景项，而是挂在同名静图下：`backgrounds/loops/<名字>.mp4`。切换器里选中那张静图，OWE 会自动改播对应循环；全屏窗口时暂停，电池下默认继续播放。

| 静图（封面） | 循环 |
| --- | --- |
| `01-dusk-sea.jpg` | `loops/01-dusk-sea.mp4`，7.0 秒黄昏海面 |
| `02-train-day.jpg` | `loops/02-train-day.mp4`，11.6 秒白天横移（0.56×） |
| `12-soot-sprites.jpg` | `loops/12-soot-sprites.mp4`，60 秒无缝煤球行走 |

`12` 的循环是把原画里的煤球拆出来重做的：20 只走来走去、随机眨眼，其余煤球烘进底板；每只的运动周期和眨眼周期都整除 60 秒，所以接缝不跳。

```bash
owe pause      # 暂停循环
owe resume     # 继续
```

### 壁纸

| # | 名称 | 文件 |
| --- | --- | --- |
| 01 | 黄昏海面（循环） | `backgrounds/01-dusk-sea.jpg` |
| 02 | 白天列车（循环） | `backgrounds/02-train-day.jpg` |
| 03 | 车厢内 | `backgrounds/03-train-car.jpg` |
| 04 | 白龙夜 | `backgrounds/04-haku-night.jpg` |
| 05 | 绿色山坡 | `backgrounds/05-green-hill.jpg` |
| 06 | 云中白龙 | `backgrounds/06-sky-dragon.jpg` |
| 07 | 水上小屋 | `backgrounds/07-house-on-water.jpg` |
| 08 | 水下铁轨 | `backgrounds/08-tracks-underwater.jpg` |
| 09 | 黄昏列车（静帧） | `backgrounds/09-sea-train-dusk.jpg` |
| 10 | 白龙过海 | `backgrounds/10-haku-over-sea.jpg` |
| 11 | 白龙·红桥夜 | `backgrounds/11-haku-bridge-night.jpg` |
| 12 | 煤球精灵（循环） | `backgrounds/12-soot-sprites.jpg` |
| 13 | 千寻·油屋外墙 | `backgrounds/13-chihiro-wall.jpg` |
| 14 | 千寻·水下 | `backgrounds/14-chihiro-underwater.jpg` |

`01`、`02` 的封面取自各自循环的首帧，所以切换时画面不会跳。`03` 来自 4020px 高清图；`12–14` 使用吉卜力官网 frame 画廊的官方剧照；其余静图来自 1080p 正片。来源：[ghibli.jp/works/chihiro/#frame](https://www.ghibli.jp/works/chihiro/#frame)。

![绿色山坡](backgrounds/05-green-hill.jpg)

用 `omarchy theme bg next` 可以按顺序切换。

### 煤球行走（可选 live 版）

`12` 自带的循环已经能动了，不需要安装任何东西。如果想要由 shell 实时驱动、可随时开关的版本（5 fps，约 5% 单核；全屏时暂停），执行：

```bash
./install.sh
```

它会把 `plugin/perrone.soot-sprites` 复制到 `~/.config/omarchy/plugins/`，再把 `12-soot-sprites.jpg` 复制成用户背景 `12-soot-sprites-live.jpg`（这份没有 loops/ 视频）并切过去——只有这个名字会激活 live 层，所以不会和视频循环叠加。关闭：`omarchy plugin disable perrone.soot-sprites`。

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
- `backgrounds/` holds fourteen 1920×1080 stills; 01, 02 and 12 each have a matching loop under `backgrounds/loops/`.
- Nothing to run for normal use; `./install.sh` is optional and adds the live, interactive soot-sprite overlay.

### Animated wallpapers

Following Omarchy's own layout, clips are not separate background entries: `backgrounds/loops/<name>.mp4` belongs to the still of the same name. Selecting that still in the switcher makes OWE play the loop; fullscreen windows pause it and battery keeps it playing by default.

| Still (poster) | Loop |
| --- | --- |
| `01-dusk-sea.jpg` | `loops/01-dusk-sea.mp4`, 7.0s dusk sea |
| `02-train-day.jpg` | `loops/02-train-day.mp4`, 11.6s daytime crossing at 0.56× |
| `12-soot-sprites.jpg` | `loops/12-soot-sprites.mp4`, 60s seamless soot walk |

The 12 loop was rebuilt from the artwork: twenty sprites stroll and blink while the rest stay baked into the floor plate; every walk and blink cycle divides 60s, so the seam does not jump.

```bash
owe pause      # pause the loop
owe resume     # resume it
```

### Wallpapers

The full list is in the table above; `omarchy theme bg next` cycles through them in order. The 01 and 02 posters are the first frame of their clips, so the switch does not jump. 03 comes from a 4020px still; 12–14 are official 1920 Ghibli stills; the rest are 1080p film frames.

### Optional: the live soot overlay

The 12 loop already animates; nothing to install. For the shell-driven version (5 fps, about 5% of one core, pauses behind fullscreen windows), run:

```bash
./install.sh
```

It copies `plugin/perrone.soot-sprites` into `~/.config/omarchy/plugins/`, then copies `12-soot-sprites.jpg` to the user background `12-soot-sprites-live.jpg` (which has no loop under it) and switches to it. Only that name activates the overlay, so it never stacks on top of the video loop. Remove it with `omarchy plugin disable perrone.soot-sprites`.

### Credits and license

The palette, configuration and scripts are MIT licensed. Every Spirited Away still and clip is © 2001 Studio Ghibli / KADOKAWA / Nippon Television / Dentsu / Toho and is included for personal, non-commercial use only. The official stills come from the [Ghibli frame gallery](https://www.ghibli.jp/works/chihiro/#frame) and are used under its personal-use terms. If you are a rights holder and want an asset removed, please open an issue. Redistributing the film frames requires permission from the rights holders.
