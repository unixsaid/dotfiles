#!/bin/sh
(pipewire) &

(pipewire-pulse) &

(sleep 0.1 && someblocks -p | dwlb -status-stdin all) &

(swaybg -i ~/pictures/wallpapers/void-ft-hazuki.png) &

(swayidle -w \
	timeout 120 'gtklock & wlopm --off "*"' \
	resume 'wlopm --on "*"' \
	timeout 240 'loginctl suspend' \
	before-sleep 'gtklock -d'
	) &

exec dwlb
