#!/usr/bin/env bash
# (writeShellApplication が set -euo pipefail を付けるので安全に書く)

BAT_DIR=$(find /sys/class/power_supply -maxdepth 1 -name 'BAT*' | head -n 1)
[ -z "$BAT_DIR" ] && exit 0

STATUS=$(cat "$BAT_DIR/status")
CAPACITY=$(cat "$BAT_DIR/capacity")

# 充電中・満充電時は何もしない
if [ "$STATUS" = "Charging" ] || [ "$STATUS" = "Full" ]; then
    exit 0
fi

STATE=${1:-}

if [ "$STATE" = "critical" ]; then
    notify-send -u critical -i battery-empty \
        "バッテリー残量が深刻です" \
        "残り ${CAPACITY}% です。至急充電してください。"
elif [ "$STATE" = "warning" ]; then
    notify-send -u normal -i battery-caution \
        "バッテリー残量低下" \
        "残り ${CAPACITY}% です。"
fi
