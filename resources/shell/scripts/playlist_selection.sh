#!/usr/bin/env bash

library="${XDG_DATA_HOME:-$HOME/.local/share}/mukke/library.json"
choice=$(jq -r '.playlists[].name' "$library" | sort -f | wofi --dmenu -i -p "Choose playlist:")

[ -z "$choice" ] && exit 0

mukke play --playlist="$choice"
mukke shuffle on
mukke next
