#!/bin/sh
# Usage: sway-mode.sh <profile>
PROFILE="$1"
CONFIG_DIR="$HOME/.config/sway"
STATE_FILE="$HOME/.local/state/sway-mode"

echo "$PROFILE" >"$STATE_FILE"

ln -sfn "$CONFIG_DIR/profile-$PROFILE.conf" "$CONFIG_DIR/profile.conf"

swaymsg reload

case "$PROFILE" in
default)
    WORKSPACE=1
    swaync-client -Ic
    pactl set-sink-mute @DEFAULT_SINK@ 0
    ;;
work1)
    WORKSPACE=5
    pactl set-sink-mute @DEFAULT_SINK@ 1
    swaync-client -Ic
    ;;
work2)
    WORKSPACE=8
    pactl set-sink-mute @DEFAULT_SINK@ 1
    swaync-client -Ic
    swaync-client -Ia "teams-for-linux"
    ;;
*)
    WORKSPACE=1
    ;;
esac

swaymsg workspace number "$WORKSPACE"

notify-send "Sway Profile" "Switched to profile: $PROFILE" -t 1000
