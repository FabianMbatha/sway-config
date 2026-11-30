#!/bin/sh
while true; do
    WIFI=$(nmcli -t -f active,ssid dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2)
    [ -z "$WIFI" ] && WIFI="Offline"
    BAT=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n1)
    STAT=$(cat /sys/class/power_supply/BAT*/status 2>/dev/null | head -n1)
    echo "$WIFI | ${BAT}% ${STAT} | $(date +'%Y-%m-%d %I:%M %p')"
    sleep 2
done
