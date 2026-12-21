#!/system/bin/sh
sleep 2
insmod /lib/wifi/wlan_drv_gen4m_6789.ko
sleep 1

setprop gm.ready 1
