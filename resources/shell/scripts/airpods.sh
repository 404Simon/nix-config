#!/usr/bin/env bash

AIRPODS_MAC="EC:46:54:29:9D:A7"
CARD="bluez_card.EC_46_54_29_9D_A7"

connected() { bluetoothctl info "$AIRPODS_MAC" | grep -q "Connected: yes"; }

profile() {
    pactl list cards | grep -A60 "Name: $CARD" | sed -n 's/.*Active Profile: //p' | head -1
}

# headset-head-unit is call mode: mono, ~24 kbit/s
a2dp() { case "$(profile)" in a2dp*) true;; *) false;; esac; }

has_a2dp() { pactl list cards | grep -A60 "Name: $CARD" | grep -q "a2dp-sink"; }

connect() {
    if ! bluetoothctl show | grep -q "Powered: yes"; then
        bluetoothctl power on
        sleep 1
    fi

    connected || bluetoothctl connect "$AIRPODS_MAC" >/dev/null 2>&1
    sleep 3

    # bluez served a card without any A2DP profile: stale link, reconnect clean
    if connected && ! has_a2dp; then
        systemctl --user restart wireplumber
        sleep 2
        bluetoothctl disconnect "$AIRPODS_MAC" >/dev/null 2>&1
        sleep 2
        bluetoothctl connect "$AIRPODS_MAC" >/dev/null 2>&1
        sleep 4
    elif ! connected; then
        systemctl --user restart wireplumber
        sleep 2
        bluetoothctl connect "$AIRPODS_MAC" >/dev/null 2>&1
        sleep 4
    fi

    if ! connected; then
        notify-send -t 2000 "AirPods" "Connection failed" -u critical
        return
    fi

    for _ in 1 2 3 4 5; do
        a2dp && break
        pactl set-card-profile "$CARD" a2dp-sink 2>/dev/null
        sleep 1
    done

    if a2dp; then
        notify-send -t 2000 "AirPods" "Connected ($(profile))"
    else
        notify-send -t 4000 "AirPods" "Couldn't switch to A2DP: something is holding the mic (call?)" -u critical
    fi
}

case "$1" in
    disconnect)
        bluetoothctl disconnect "$AIRPODS_MAC" >/dev/null 2>&1
        notify-send -t 2000 "AirPods" "Disconnected"
        ;;
    *)
        connect
        ;;
esac
