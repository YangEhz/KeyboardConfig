#!/bin/bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.config/karabiner"

if [ ! -d "/Applications/Karabiner-Elements.app" ]; then
  echo "未检测到 Karabiner-Elements，建议先安装：brew install --cask karabiner-elements"
fi

mkdir -p "$TARGET_DIR"
if [ -f "$TARGET_DIR/karabiner.json" ]; then
  cp "$TARGET_DIR/karabiner.json" "$TARGET_DIR/karabiner.json.bak.$(date +%Y%m%d%H%M%S)"
fi

cp "$SCRIPT_DIR/karabiner.json" "$TARGET_DIR/karabiner.json"
cp "$SCRIPT_DIR/wake-erhao.sh" "$TARGET_DIR/wake-erhao.sh"
chmod +x "$TARGET_DIR/wake-erhao.sh"

if [ ! -f "$TARGET_DIR/wake.env" ]; then
  cp "$SCRIPT_DIR/wake.env.example" "$TARGET_DIR/wake.env"
  echo "已生成 $TARGET_DIR/wake.env 模板，如需一键唤醒副机请按需填写 IP/MAC。"
fi

echo "完成：Karabiner 配置已同步到 $TARGET_DIR（若更换了不同型号外接键盘，请更新 karabiner.json 中的 vendor_id/product_id）。"
