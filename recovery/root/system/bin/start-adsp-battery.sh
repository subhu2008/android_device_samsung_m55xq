#!/system/bin/sh

adsp_state=""
i=0
while [ "$i" -lt 100 ]; do
    for r in /sys/class/remoteproc/remoteproc*; do
        [ -r "$r/name" ] || continue
        if [ "$(cat "$r/name" 2>/dev/null)" = "3000000.remoteproc-adsp" ]; then
            adsp_state="$r/state"
            break
        fi
    done
    [ -n "$adsp_state" ] && break
    sleep 0.1
    i=$((i + 1))
done

if [ -n "$adsp_state" ] && [ -w "$adsp_state" ]; then
    if [ "$(cat "$adsp_state" 2>/dev/null)" != "running" ]; then
        echo start > "$adsp_state"
    fi
elif [ -w /sys/kernel/boot_adsp/boot ]; then
    echo 1 > /sys/kernel/boot_adsp/boot
fi

i=0
while [ ! -r /sys/class/power_supply/battery/capacity ] && [ "$i" -lt 100 ]; do
    sleep 0.1
    i=$((i + 1))
done

setprop vendor.twrp.battery.ready 1
