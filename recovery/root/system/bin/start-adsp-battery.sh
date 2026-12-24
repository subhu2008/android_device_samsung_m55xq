#!/system/bin/sh

i=0
while [ ! -e /sys/kernel/boot_adsp/boot ] && [ "$i" -lt 100 ]; do
    sleep 0.1
    i=$((i + 1))
done

if [ -e /sys/kernel/boot_adsp/boot ]; then
    echo 1 > /sys/kernel/boot_adsp/boot
fi

i=0
while [ ! -r /sys/class/power_supply/battery/capacity ] && [ "$i" -lt 150 ]; do
    sleep 0.1
    i=$((i + 1))
done

setprop vendor.twrp.battery.ready 1
