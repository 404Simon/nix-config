#!/usr/bin/env bash

choice=$(mukke library | wofi --dmenu -i -p "Choose song:")

[ -z "$choice" ] && exit 0

mukke queue --next -- "$choice"
