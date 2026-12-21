#!/system/bin/sh
# 用法（TWRP 里）: sh /data/udhcpc.sh
# 前提: busybox 已放到 /data/busybox，wlan0 已 up 且 wpa_state=COMPLETED

BB=./busybox
IF=wlan0

[ -x "$BB" ] || { echo "缺少 $BB"; exit 1; }
chmod 755 "$BB" 2>/dev/null

echo "== 运行前状态 =="
$BB ifconfig "$IF" 2>/dev/null | head -3

echo "== 执行 DHCP =="
$BB udhcpc -i "$IF" -n -q -t 5 -T 3 -s ./udhcpc.script
echo "udhcpc_rc=$?"

echo "== 运行后状态 =="
$BB ifconfig "$IF" | head -3
$BB route -n 2>/dev/null

echo "== 连通性 =="
$BB ping -c 2 -W 3 223.5.5.5
ping -c 2 baidu.com
busybox wget -O - http://www.baidu.com 2>&1 | head -20
