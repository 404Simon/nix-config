#!/usr/bin/env bash

homes=($(find ~/dev -maxdepth 1 -mindepth 1 -type d -name '*-Home' -exec basename {} \;))

target=$(gum filter "${homes[@]}")

[ -n "$target" ] && echo "cd ~/dev/$target"
