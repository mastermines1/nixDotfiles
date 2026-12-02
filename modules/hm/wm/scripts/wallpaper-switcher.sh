#!/usr/bin/env bash

MONITORS=$(hyprctl monitors -j | jq '.[] | .name')

for m in "${MONITORS[@]}"
do
	ARG="$HOME/.dotfiles/style/image/"$(ls ~/.dotfiles/style/image | fuzzel -p $m --dmenu)
	hyprctl hyprpaper wallpaper HDMI-A-1, "$ARG"
done

