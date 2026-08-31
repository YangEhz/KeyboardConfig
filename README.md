# KeyboardConfig

个人键盘的 VIA 键位配置与说明。目前收录：**EPOMAKER Hack59**（59 键 HHKB 布局），改造目标是贴合 macOS 原生操作。

> 速查卡：打开 [`keymap-cheatsheet.html`](keymap-cheatsheet.html)，里面是三张键盘图（打字层 / Fn 层 / 鼠标层）。

## 文件说明

| 文件 | 说明 |
|---|---|
| **`hack59-mac-with-mouse.layout.json`** | **⭐ 当前使用**：Mac 键位 + 独立鼠标层 |
| `hack59-mac-no-mouse.layout.json` | 上一版：只有 Mac 键位，没有鼠标层 |
| `hack59-mac-caps-unchanged.layout.json` | 备用：Caps 位保持出厂（VIA 不认 mod-tap 写法时用） |
| `keymap-cheatsheet.html` | 键位速查卡，浏览器打开 |
| `factory/factory-default.layout.json` | **出厂键位，回退用** |
| `factory/factory-keymap-snapshot.md` | 出厂四层键位的可读对照表 |
| `factory/via-keyboard-definition.json` | VIA 键盘定义文件（描述设备与物理布局，**不含键位**） |
| `factory/hack59-manual.pdf` | 官方说明书 |

## 怎么用

VIA →「键位配置」→ 左侧菜单最下面「保存 + 加载」→「加载」→ 选对应的 `.layout.json`。

加载后按 **`Fn+O`** 切到 Mac 模式，否则键盘停在 Windows 层，改动看不出来。

---

## 根因：为什么这块键盘没有 Ctrl

Epomaker 官方固件的按键宏 `LAYOUT_tkl_ansi` 有 **61 个位置**，而 Hack59 只有 **59 颗键**。多出来的两个矩阵坐标被分配了真实键码，但物理上是挡块，没有轴：

- `[5,0]` = `KC_LCTL` ← **左 Ctrl 焊在了不存在的键上**
- `[5,12]` = `KC_APP`

Caps 位的厂商自定义键 `CAP_CTRL`（说明书写「短按大小写切换，长按为 CTRL 键切换」）**实测长按并不是 Ctrl，只是开大写锁定**，所以换成了标准 mod-tap。

## 关键事实

- 层结构：`layer 0` = Windows 基础层（Fn = `MO(2)`），`layer 1` = Mac 基础层（Fn = `MO(3)`），`layer 2` = **已征用为鼠标层**，`layer 3` = Mac Fn 层
- 模式切换：**`Fn+I` = Windows，`Fn+O` = Mac**。侧面那个拨钮是 BT / 2.4G / USB 的连接方式，不是系统模式
- 导出格式：`layers` 为 4 × 96 数组，按矩阵行优先（6 行 × 16 列），索引 = `row*16 + col`，空位 `KC_NO`
- `vendorProductId` = 917516318 = `0x36B0301E`
- 固件 `info.json` 里 `"mousekey": true`，所以鼠标键不用刷固件，改键位即可用
- 鼠标速度 / 加速曲线 / 滚轮步进全是**编译期宏**，VIA 协议里没有对应通道，调不了

## 当前键位

### layer 1 · Mac 打字层
- Caps 位 = `MT(MOD_LCTL, KC_CAPS)`，轻点 = Caps Lock（切中英），长按 = Ctrl
- 底排 `⌥ ⌘ 空格 ⌘ ⌥` 保持出厂（已是 Mac 顺序）；右 `⌥` 留给 macOS 语音输入

### layer 3 · Mac Fn 层
| 按键 | 功能 | 出厂是 |
|---|---|---|
| `Fn+W / A / S / D` | ↑ ← ↓ → | 蓝牙2 / A / ↑ / D |
| `Fn+Z` | **开 / 关鼠标层** | ← |
| `Fn+Q` / `Fn+E` / `Fn+R` | 蓝牙通道1 / 通道3 / 2.4G | 同左 |
| `Fn+;` / `Fn+'` | **上一个 / 下一个词** `LALT(←/→)` | 灯光色相 |
| `Fn+[` / `Fn+]` | **行首 / 行尾** `LGUI(←/→)`，配 ⇧ 可选中 | 灯效速度 |
| `Fn+,` / `Fn+.` | 上一个 / 下一个桌面 `LCTL(←/→)` | 背光亮度 |
| `Fn+K` / `Fn+L` | 背光亮度 − / + | 灯光饱和度 |
| `Fn+⌫` | Delete 前删除 | 背光开关 |
| `Fn+P` | 背光开关 | `P` |
| `Fn+空格` | **普通空格**（恢复出厂已拆除） | `QK_CLEAR_EEPROM` |

放弃的：蓝牙通道 2、Mac Fn 层的灯光色相 / 饱和度 / 速度（VIA「灯光」页仍可调）。

> 行首 / 行尾也可以用 macOS 内建的 emacs 绑定 `按住 Caps + A` / `E`（两键同手，更快）；
> `Fn+[` / `Fn+]` 的价值在于**配 ⇧ 能扩展选区**，这是 `⌃A/⌃E` 做不到的。

### layer 2 · 鼠标层（`Fn+Z` 进入，`Esc` 退出）
| 键 | 功能 |
|---|---|
| `W A S D` | 光标 ↑ ← ↓ → |
| `J / K / L` | 左键 / 中键 / 右键 |
| `U / M` | 滚轮 ↑ / ↓ |
| `;` / `'` | 按住 = 慢速 / 快速（`MS_ACCEL0/2`） |
| `空格` | 左键（左拇指，配合 WASD 可单手拖拽） |
| 其余 46 键 | `KC_TRNS` 透传，所以 Cmd / Shift / Ctrl 照常，Cmd+点击、Shift+滚轮横滚都可用 |

代价：Windows 的 Fn 层没了（切到 Windows 模式时 Fn 层就是鼠标层）。

## 换设备配对

1. 先确认侧面拨钮在 **BT** 档
2. 长按 `Fn+Q` 三秒，指示灯快闪
3. 在新设备蓝牙列表选 `EPOMAKER Hack59-1`
4. 指示灯常亮 = 配对成功

短按 `Fn+Q` 是切回已配对的设备1；`Fn+R` 长按三秒是 2.4G 对码；`Fn+右⇧` 查电量。

## 踩过的坑

1. **别改 `via-keyboard-definition.json`** —— 那是键盘*定义*文件，只描述设备和物理布局，`layers` 字段根本不存在。键位在 VIA 导出的 `*.layout.json` 里。
2. **VIA 的「保存 + 加载」不在设置页**，在「键位配置」标签的左侧菜单最下面。
3. **改完必须按 `Fn+O`**，否则键盘停在 Windows 层，Mac 层的改动看不出来。
4. **验证 Ctrl 不能用「Caps + 方向键」测** —— 这键盘出厂就没有方向键。用「按住 Caps + A，看光标跳不跳行首」。
5. `MT(MOD_LCTL, KC_CAPS)` 这种写法 VIA 能吃；`LCTL_T(KC_CAPS)` 据社区反馈不行。
6. macOS 对 Caps Lock 有内置延迟，mod-tap 的轻点理论上可能被吞（实测正常）。若失灵，对策是 Caps 位改纯 Ctrl，中英切换换成 `Ctrl+空格`。
7. **鼠标层用 toggle 而不是 momentary 是对的**：QMK [#13762](https://github.com/qmk/qmk_firmware/issues/13762)，用 `MO` 承载鼠标层时松开触发键会清掉鼠标按键状态，拖拽会中途掉键。
8. 已知 QMK 缺陷：滚轮容易一按连滚好几格（[#5690](https://github.com/qmk/qmk_firmware/issues/5690)）；老版本有「光标静止时点击不生效」（[#24455](https://github.com/qmk/qmk_firmware/issues/24455)）。

9. **鼠标层的滚轮方向会被「自然滚动」拧反**：macOS 系统设置 → 鼠标 → 自然滚动 打开时，键盘发出的 `KC_MS_WH_UP` 会被解释成「内容跟着手指走」，页面反而往下滚。修法是在键位里把 `U` / `M` 的键码对调（当前配置已对调），而不是去关那个全局开关——关了会连实体鼠标的滚轮方向一起反掉。

## 配套的软件层（2026-08-31 落地）

键盘只能解决"按什么键"，"点屏幕上哪个东西"要靠软件。这套组合实测下来够用了。

### Shortcat（免费，全系统）

`brew install --cask shortcat` → 打开 App → 给**辅助功能权限**（系统设置 → 隐私与安全性 → 辅助功能）→ 设成开机自启。

| 操作 | 按法 |
|---|---|
| 唤起 | `⌘⇧Space` |
| 直接打元素名字，模糊匹配 | 打几个字母 → `Enter` |
| 铺满标签（不知道打什么时） | `⌥` |
| 单击 / 双击 / 右键 | `Enter` / 连按两下 `Enter` / `⌃Enter` |
| 直接点第 N 个 | 按住 `⌘` 看编号，按 `⌘+数字` |
| 滚动 | 按住 `Space` + 方向键 |

它同时搜**菜单命令**和**已打开的窗口**，不只是界面按钮。

**建议改的默认值**：标签自动出现的延迟默认 2 秒，改到 0.3~0.5 秒。

### Vimium C（免费，只在网页内）

Chrome 装扩展。`f`/`F` 给链接铺标签，`j k` 滚动，`d u` 半页，`gg G` 到头尾，`/` 页内查找，`t x J K` 管标签页。

装它是因为 **Shortcat 最弱的就是滚动**（必须按住 Space），网页里用 Vimium 顺畅得多。

### macOS 原生（零成本）

- **`⌘⇧/`** —— 搜索当前 App **整个菜单栏**的命令并直接执行，等于每个 App 自带的命令面板。不依赖无障碍 API，所以任何有菜单栏的 App 都能用
- **全键盘访问**（辅助功能 → 键盘）—— Tab 遍历窗口内几乎所有控件，空格 = 点击
- `⌃F2` 聚焦菜单栏、`⌃F3` 聚焦 Dock

### 分工

| 场景 | 用什么 |
|---|---|
| 网页里的链接、滚动 | Vimium C |
| 其它 App 的按钮 | Shortcat |
| 菜单里的命令 | `⌘⇧/` 或 Shortcat |
| 文字光标移动 | 键盘 Fn 层 + `按住 Caps + A/E` |
| **微信** | **真实鼠标** |

### 实测兼容性

本机实测于 2026-08-31：

- ✅ **Xcode / VSCode / 飞书 / Chrome / Codex 桌面版** —— Shortcat 都能正常铺标签。**Electron 应用只要接了 macOS 无障碍接口就没问题**，飞书和 VSCode 都接了（这推翻了"Electron 一定不行"的普遍预期）
- ❌ **微信 Mac 版** —— 铺不出标签。它用一整套自研渲染引擎（`andromeda` / `ilink*` framework + `libEGL`），界面不是标准 Cocoa 控件。虽然有开源项目能用 `AXUIElement` 读到微信里**写死 ID 的特定元素**，但那是定向脚本，和 hint 工具需要的"全窗口自动枚举"是两回事
- ⚠️ 这类工具一律救不了的：**系统通知弹窗**、**拖拽操作**、Canvas 自绘的应用（Figma 这类）

> 两条和网上资料不一致、以本机实测为准的结论：
> 1. [openai/codex#25740](https://github.com/openai/codex/issues/25740) 报告 Codex 桌面版整个窗口对无障碍 API 不可见（issue 仍 open），**但本机实测可用** —— 可能已修复或版本差异
> 2. 网上能查到"微信的 AX 树是通的"，那指的是定向脚本能读到特定元素，**不等于 hint 工具能用**


## 变更历史

- **2026-08-31**：修正实测兼容性——Codex 桌面版实际可用，微信实际不可用（与网上资料相反，以本机实测为准）
- **2026-08-31**：记录配套软件层（Shortcat + Vimium C + 系统原生），含实测兼容性
- **2026-08-31**：Fn 层加入文本导航——`Fn+;/'` 按词跳、`Fn+[/]` 行首行尾（牺牲灯光色相与灯效速度）
- **2026-08-31**：对调鼠标层 `U`/`M` 的滚轮键码，修正「自然滚动」导致的方向反转
- **2026-08-31**：加入鼠标层（`Fn+Z`）；方向键从 HHKB 的 `[;'/` 改到 `WASD`；`[;'/` 还原成灯光键；拆掉 `Fn+空格` 的恢复出厂
- **2026-08-28**：Caps 位改 mod-tap 补回 Ctrl；方向键上 `[;'/`；`Fn+,/.` 切桌面；`Fn+⌫` 前删除；背光开关挪到 `Fn+P`
