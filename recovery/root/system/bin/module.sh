#!/system/bin/sh
#insmod mtk_low_battery_throttling.ko
#sleep 0.3
#insmod mtk_dynamic_loading_throttling.ko
#sleep 0.3
#insmod mtk_mdpm.ko
#sleep 0.3
#insmod mtk_pbm.ko
#sleep 0.3

insmod /lib/wifi/ccci_util_lib.ko
sleep 0.3
insmod /lib/wifi/ccci_auxadc.ko
sleep 0.3
insmod /lib/wifi/rps_perf.ko
sleep 0.3
insmod /lib/wifi/ccmni.ko
sleep 0.3

insmod /lib/wifi/ccci_md_all.ko
sleep 1

insmod /lib/wifi/connadp.ko
sleep 0.4
insmod /lib/wifi/btif_drv.ko
sleep 0.4
insmod /lib/wifi/wmt_drv.ko
sleep 0.5

insmod /lib/wifi/mddp.ko
sleep 0.4
insmod /lib/wifi/wmt_chrdev_wifi.ko
sleep 0.4

setprop wmt.ready 1

#insmod wlan_drv_gen4m_6789.ko

#dmesg | grep -E 'wlan|wmt|wifi|connac'

