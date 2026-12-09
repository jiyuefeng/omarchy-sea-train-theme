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
- `backgrounds/`：28 个背景，其中 2 个循环视频、26 张 1920×1080 剧照。
- 没有需要手动执行的脚本，克隆后即可使用。

### 动态壁纸

`01-sea-train-hd2.mp4` 是 7.0 秒的黄昏海面循环，`02-sea-train-day-slow.mp4` 是 11.6 秒的白天横移（放慢到 0.56×）。两者都由 OWE 播放：全屏窗口时自动暂停，电池下默认继续播放。03 来自 4020px 高清图；05、07、17、21、23–28 是吉卜力官方 1920 剧照；其余静图来自 1080p 正片。2160p HFR 源经对比确认是上采样，清晰度反而不如原生 1080p，所以没有采用。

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
| 05 | 无脸男·桥 | `backgrounds/05-no-face-bridge.jpg` |
| 06 | 油屋倒影 | `backgrounds/06-bathhouse-reflection.jpg` |
| 07 | 油屋外墙夜 | `backgrounds/07-bathhouse-exterior-night.jpg` |
| 08 | 窗边看海 | `backgrounds/08-window-sea.jpg` |
| 09 | 海中的无脸男 | `backgrounds/09-sea-no-face.jpg` |
| 10 | 海堤与铁轨 | `backgrounds/10-sea-tracks.jpg` |
| 11 | 长站台 | `backgrounds/11-platform.jpg` |
| 12 | 绿色山坡 | `backgrounds/12-green-hill.jpg` |
| 13 | 云中白龙 | `backgrounds/13-sky-dragon.jpg` |
| 14 | 红桥与天空 | `backgrounds/14-red-bridge-sky.jpg` |
| 15 | 油屋入口 | `backgrounds/15-entrance.jpg` |
| 16 | 雨中油屋 | `backgrounds/16-rain-bathhouse.jpg` |
| 17 | 街道 | `backgrounds/17-street.jpg` |
| 18 | 夜山列车 | `backgrounds/18-night-mountains.jpg` |
| 19 | 水上小屋 | `backgrounds/19-house-on-water.jpg` |
| 20 | 水下铁轨 | `backgrounds/20-tracks-underwater.jpg` |
| 21 | 海上木盆 | `backgrounds/21-sea-tub.jpg` |
| 22 | 黄昏列车（静帧） | `backgrounds/22-sea-train-dusk.jpg` |
| 23 | 无脸男·水下铁轨 | `backgrounds/23-no-face-tracks.jpg` |
| 24 | 白龙过海 | `backgrounds/24-haku-over-sea.jpg` |
| 25 | 白龙·红桥夜 | `backgrounds/25-haku-bridge-night.jpg` |
| 26 | 煤球精灵 | `backgrounds/26-soot-sprites.jpg` |
| 27 | 千寻·油屋外墙 | `backgrounds/27-chihiro-wall.jpg` |
| 28 | 千寻·水下 | `backgrounds/28-chihiro-underwater.jpg` |

05、07、17 和 21–28 使用吉卜力官网 frame 画廊的官方剧照，来源：[ghibli.jp/works/chihiro/#frame](https://www.ghibli.jp/works/chihiro/#frame)。

![油屋倒影](backgrounds/06-bathhouse-reflection.jpg)
![窗边看海](backgrounds/08-window-sea.jpg)
![海中的无脸男](backgrounds/09-sea-no-face.jpg)
![绿色山坡](backgrounds/12-green-hill.jpg)

用 `omarchy theme bg next` 可以按顺序切换。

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
- `backgrounds/` holds 28 backgrounds: two looping videos and twenty-six 1920×1080 stills.
- No scripts to run; cloning the theme is enough.

### Animated wallpapers

`01-sea-train-hd2.mp4` is a 7.0-second loop of the sea at dusk, and `02-sea-train-day-slow.mp4` is an 11.6-second horizontal crossing slowed to 0.56×. Both play through OWE, which pauses video when a fullscreen window is shown and keeps playing on battery by default. 03 comes from a 4020px still; 05, 07, 17, 21 and 23–28 are official 1920 Ghibli stills; the rest are 1080p film frames. The 2160p HFR source turned out to be an upscale that looked softer than native 1080p, so it is not used.

```bash
owe pause      # pause
owe resume     # resume
```

### Wallpapers

The full list is in the table above; `omarchy theme bg next` cycles through them in order. Frames 05, 07, 17 and 21–28 use official stills from the [Ghibli frame gallery](https://www.ghibli.jp/works/chihiro/#frame).

### Credits and license

The palette, configuration and scripts are MIT licensed. Every Spirited Away still and clip is © 2001 Studio Ghibli / KADOKAWA / Nippon Television / Dentsu / Toho and is included for personal, non-commercial use only. The official stills come from the [Ghibli frame gallery](https://www.ghibli.jp/works/chihiro/#frame) and are used under its personal-use terms. If you are a rights holder and want an asset removed, please open an issue. Redistributing the film frames requires permission from the rights holders.
