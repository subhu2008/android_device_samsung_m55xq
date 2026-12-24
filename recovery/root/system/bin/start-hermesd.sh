#!/system/bin/sh

while true; do
    if grep -q ' /data ' /proc/mounts 2>/dev/null && [ -d /data/vendor/gatekeeper ] && [ -e /dev/k250a ]; then
        break
    fi
    sleep 0.2
done

exec /system/bin/hermesd /data/vendor/gatekeeper
