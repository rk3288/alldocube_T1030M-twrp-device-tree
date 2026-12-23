#!/system/bin/sh
# YUE~
sleep 0.1
rm -f /prop.default
cp /bak/prop.default /
sleep 0.3
chown 0:0 /prop.default
chmod 644 /prop.default
mount /dev/block/by-name/metadata /metadata
sleep 0.3
ls -a /prop.default > /tmp/prop.log
cat /prop.default > /tmp/propfile.log
/system/bin/keydate > /tmp/src.txt
echo starting keydate
resetprop ro.secure 0
resetprop ro.adb.secure 0
resetprop ro.debuggable 1
sleep 0.5
# resetprop ro.build.version.security_patch "2030-12-31"
# resetprop ro.keymaster.xxx.security_patch "2030-12-31"
# resetprop ro.build.version.security_patch "2030-12-31"
# resetprop ro.bootimage.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.bootimage.build.date.utc "1924905600"
# resetprop ro.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.build.date.utc "1924905600"
# resetprop ro.odm.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.odm.build.date.utc "1924905600"
# resetprop ro.odm_dlkm.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.odm_dlkm.build.date.utc "1924905600"
# resetprop ro.product.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.product.build.date.utc "1924905600"
# resetprop ro.system.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.system.build.date.utc "1924905600"
# resetprop ro.system_ext.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.system_ext.build.date.utc "1924905600"
# resetprop ro.system.build.version.release_or_codename "99.87.36"
# resetprop ro.vendor.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.vendor.build.date.utc "1924905600"
# resetprop ro.vendor_dlkm.build.date "Tue Dec 31 08:00:00 CST 2030"
# resetprop ro.vendor_dlkm.build.date.utc "1924905600"
# resetprop ro.vendor.build.security_patch "2030-12-31"

src="/tmp/src.txt"
read -r l < "$src"
tmp="${l#*OS_PATCHLEVEL: }"
secpatch="${tmp}-02"

resetprop ro.build.version.security_patch "$secpatch"
resetprop sys.usb.config "none"
stop adbd
mkdir -p /mnt/vendor/persist
mkdir -p /mnt/vendor/nvcfg
mkdir -p /mnt/vendor/nvdata
mkdir -p /mnt/vendor/protect_f
mkdir -p /mnt/vendor/protect_s
busybox --install -s /system/bin/
sleep 0.5
# umount -l /vendor
# umount -l /vendor_dlkm
setprop crypto.ready 1
