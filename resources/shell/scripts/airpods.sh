#!/usr/bin/env bash

AIRPODS_MAC="EC:46:54:29:9D:A7"
ID="${AIRPODS_MAC//:/_}"
CARD="bluez_card.$ID"
SINK="bluez_output.$ID.1"
PROFILE="a2dp-sink" # A2DP with AAC; a2dp-sink-sbc / -sbc_xq are the SBC fallbacks

connected() { bluetoothctl info "$AIRPODS_MAC" | grep -q "Connected: yes"; }

profile() {
    pactl list cards | grep -A80 "Name: $CARD" | sed -n 's/.*Active Profile: //p' | head -1
}

has_aac() { pactl list cards | grep -A80 "Name: $CARD" | grep -q "^[[:space:]]*$PROFILE:"; }

sink_exists() { pactl list sinks short | grep -q "$SINK"; }

# Play a short burst of silence and see if bluez can actually start the stream.
# After suspend/resume the link often looks fine but every stream start fails
# ("Acquire ... returned error", "Bad Acceptor SEID"), so nothing plays.
healthy() {
    sink_exists || return 1
    local since
    since=$(date '+%Y-%m-%d %H:%M:%S')
    sleep 1
    head -c 96000 /dev/zero |
        timeout 5 pw-cat --playback --raw --target "$SINK" \
            --format s16 --rate 48000 --channels 2 - >/dev/null 2>&1 || return 1
    sleep 1
    ! journalctl --user -u wireplumber --since "$since" --no-pager -q 2>/dev/null |
        grep -qE "Acquire .* returned error|Failure in Bluetooth audio transport"
}

good() { [ "$(profile)" = "$PROFILE" ] && healthy; }

set_aac() {
    for _ in 1 2 3; do
        [ "$(profile)" = "$PROFILE" ] && return 0
        pactl set-card-profile "$CARD" "$PROFILE" 2>/dev/null
        sleep 1
    done
    [ "$(profile)" = "$PROFILE" ]
}

reconnect() {
    bluetoothctl disconnect "$AIRPODS_MAC" >/dev/null 2>&1
    sleep 3
    bluetoothctl connect "$AIRPODS_MAC" >/dev/null 2>&1
    for _ in $(seq 10); do
        connected && has_aac && break
        sleep 1
    done
    sleep 1
}

connect() {
    if ! bluetoothctl show | grep -q "Powered: yes"; then
        bluetoothctl power on
        sleep 1
    fi

    if ! connected; then
        bluetoothctl connect "$AIRPODS_MAC" >/dev/null 2>&1
        sleep 4
    fi

    # escalate: plain profile switch -> clean reconnect -> restart wireplumber + reconnect
    for step in switch reconnect restart; do
        case "$step" in
            reconnect) reconnect ;;
            restart)
                systemctl --user restart wireplumber
                sleep 3
                reconnect
                ;;
        esac
        connected || continue
        set_aac && healthy && break
    done

    if ! connected; then
        notify-send -t 3000 "AirPods" "Connection failed" -u critical
    elif good; then
        notify-send -t 2000 "AirPods" "Connected (AAC)"
    elif [ "$(profile)" != "$PROFILE" ]; then
        notify-send -t 4000 "AirPods" "Stuck on $(profile): something is holding the mic (call?)" -u critical
    else
        notify-send -t 4000 "AirPods" "Connected, but audio stream fails. Try putting them in the case and rerun" -u critical
    fi
}

case "$1" in
    disconnect)
        bluetoothctl disconnect "$AIRPODS_MAC" >/dev/null 2>&1
        notify-send -t 2000 "AirPods" "Disconnected"
        ;;
    status)
        echo "connected: $(connected && echo yes || echo no)"
        echo "profile:   $(profile)"
        echo "healthy:   $(healthy && echo yes || echo no)"
        ;;
    *)
        connect
        ;;
esac
