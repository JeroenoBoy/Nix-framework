#!/usr/bin/sh

pkill swaync

hyprctl reload
laishell reload
swaync &
