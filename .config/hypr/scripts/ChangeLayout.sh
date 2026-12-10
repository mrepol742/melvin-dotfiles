#!/usr/bin/env bash
# for changing Hyprland Layouts (Master or Dwindle) on the fly

notif="$HOME/.config/swaync/images/ja.png"

LAYOUT=$(hyprctl -j getoption general:layout | jq -r '.str')

case $LAYOUT in
"master")
	# SUPER+O = togglesplit only makes sense in dwindle
	hyprctl eval '
		hl.config({ general = { layout = "dwindle" } })
		hl.bind("SUPER + O", hl.dsp.layout("togglesplit"), { description = "toggle split (dwindle)" })
	' >/dev/null
	notify-send -e -u low -i "$notif" " Dwindle Layout"
	;;
"dwindle")
	# Drop togglesplit binding on SUPER+O when switching back to master
	hyprctl eval '
		hl.config({ general = { layout = "master" } })
		hl.unbind("SUPER + O")
	' >/dev/null
	notify-send -e -u low -i "$notif" " Master Layout"
	;;
*) ;;

esac
