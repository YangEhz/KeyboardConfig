# 87 键有线键盘 · macOS Karabiner-Elements 配置

适用于 **Windows 87 键（`1204 / 16450`）** 和 **罗技 K380 for Mac（`1133 / 45922`）**，不影响 MacBook 自带键盘。

> 注：K380 for Mac 原生已是 Mac 底排，因此仅复用 **`Caps` 唯一功能层**，不启用空格长按 `Cmd` 和左侧 `Alt/Win` 互换。

## 换机一键安装

```bash
brew install --cask karabiner-elements
./karabiner-87/install.sh
```

> 如需使用「一键唤醒另一台 Mac」，编辑 `~/.config/karabiner/wake.env` 填入目标机器的 SSH 地址、IP 和网卡 MAC。

## 核心键位速查

| 区域 | 按键 | 功能 |
|---|---|---|
| **基础修饰** | 空格短按 / 长按 | 空格 / `Command`（大拇指原地按 `⌘C/⌘V`） |
| **基础修饰** | 左 `Alt ↔ Win` | `⌘` / `⌥`（右侧两键保持原样） |
| **右上角三键** | `PrtSc` / `ScrLk` / `Pause` | 区域截图（`⌘⇧4`）/ 锁屏（`⌃⌘Q`）/ 一键唤醒副机 |
| **行导航** | `Home` / `End` | 跳行首 / 行尾（支持 `Shift` 选区） |
| **媒体音量** | `F7`–`F12` | 上一首 / 播放暂停 / 下一首 / 静音 / 音量− / 音量+ |

### `Caps Lock` 唯一功能层（短按切中英，长按激活，松开即回打字）

```
左手（文字导航 + 双机）                右手（鼠标微调，手不离主区）
1 回主机   2 去副机   3 唤醒副机       U 滚轮↑    I 光标↑    O 右键
Q 按词←    W ↑        E 按词→         H 左键     J 光标←    K 光标↓   L 光标→   ; 慢速精调
A ←        S ↓        D →             M 滚轮↓
Z 行首                C 行尾
```
