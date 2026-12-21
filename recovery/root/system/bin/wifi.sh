#!/system/bin/sh
ps -A | grep '[w]mt_launcher'
lsmod | grep -E 'wlan|wmt|cfg80211'
ls -l /dev/wmtWifi* /dev/wmt* 2>/dev/null
cat /proc/devices | grep -Ei 'wmt|wifi|505'
ls /sys/class/ieee80211/ 2>/dev/null


if [ ! -e /dev/wmtWifi ]; then
    mknod /dev/wmtWifi c 505 0
    chmod 666 /dev/wmtWifi
fi


#dmesg -C


echo 1 > /dev/wmtWifi
echo "write_rc=$?"

sleep 3


dmesg > /tmp/wifi_after_echo.log
ls /sys/class/net/
cat /proc/net/dev
