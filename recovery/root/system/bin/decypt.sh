#!/system/bin/sh
start gatekeeperd
sleep 10
umount -l /data
sleep 1
mount /data
touch /tmp/remount_Success
exit 0