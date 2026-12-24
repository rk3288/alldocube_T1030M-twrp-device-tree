#!/system/bin/sh

if [ -e /twres/changelog.txt ]; then
    echo "OFRP=1.1" > /data/recovery/version
else
    echo "TWRP=4.0" > /data/recovery/version
fi