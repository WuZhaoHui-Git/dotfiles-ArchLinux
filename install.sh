#!/usr/bin/env bash

# 获取脚本的绝对路径
SCRIPT_PATH=$(readlink -nf "$0")
# 获取脚本所在目录的绝对路径
SCRIPT_DIR=$(dirname "$SCRIPT_PATH")

# 加载脚本
for file in "$SCRIPT_DIR"/bin/*; do
	ln -snf "$file" "$HOME"/.local/bin
done

# 加载shell环境
for file in "$SCRIPT_DIR"/config/.[!.]*; do
	if [[ -f $file && $file != .git* ]]; then
		ln -nf "$file" "$HOME"
	fi
done

# 加载配置文件
mkdir -p "$HOME/.config"
for file in "$SCRIPT_DIR"/config/*; do
	if [[ -d $file ]]; then
		ln -snf "$file" "$HOME/.config"
	elif [[ -f $file && $file == *flags.conf ]]; then
		ln -nf "$file" "$HOME/.config"
	fi
done

# 加载主题配置文件
mkdir -p "$HOME/.config/themes"
for file in "$SCRIPT_DIR"/themes/*; do
	if [[ -d $file ]]; then
		ln -snf "$file" "$HOME/.config/themes"
	fi
done

# 加载默认主题
ln -snf "$HOME/.config/themes/catppuccin-mocha" "$HOME/.config/themes/current"

# 特殊应用主题处理
mkdir -p "$HOME/.config/btop/themes"
ln -snf "$HOME/.config/themes/current/btop.theme" "$HOME/.config/btop/themes/current.theme"

mkdir -p "$HOME/.config/eza"
ln -snf "$HOME/.config/themes/current/eza/theme.yaml" "$HOME/.config/eza/theme.yml"

mkdir -p "$HOME/.config/fuzzel/themes"
ln -snf "$HOME/.config/themes/current/fuzzel/current" "$HOME/.config/fuzzel/themes"

mkdir -p "$HOME/.config/hypr/optional"
ln -snf "$HOME/.config/themes/current/hypr/theme.lua" "$HOME/.config/hypr/optional"

mkdir -p "$HOME/.confg/kitty/themes"
ln -snf "$HOME/.config/themes/current/kitty/current.conf" "$HOME/.config/kitty/themes"

mkdir -p "$HOME/.config/nvim/lua/plugins"
ln -snf "$HOME/.config/themes/current/nvim/theme.lua" "$HOME/.config/nvim/lua/plugins"

mkdir -p "$HOME/.config/rofi/themes"
ln -snf "$HOME/.config/themes/current/rofi/current.rasi" "$HOME/.config/rofi/themes"

mkdir -p "$HOME/.config/waybar/styles"
ln -snf "$HOME/.config/themes/current/waybar/theme.css" "$HOME/.config/waybar/styles"

mkdir -p "$HOME/.config/yazi/flavors"
ln -snf "$HOME/.config/themes/current/yazi/current.yazi" "$HOME/.config/yazi/flavors"
ln -snf "$HOME/.config/themes/current/yazi/theme.toml" "$HOME/.config/yazi/theme.toml"
