#!/usr/bin/sh

pkill swaync
pkill hypridle

hyprctl reload
laishell reload
swaync & hypridle &
