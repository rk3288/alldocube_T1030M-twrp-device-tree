#!/bin/bash

cp ./events.cpp ../bootable/recovery/minuitwrp/
cp ./KeyUtil.cpp ../system/vold/
cp ./FsCrypt.cpp ../system/vold/
cp ./fs_mgr.cpp ../system/core/fs_mgr/
sleep 1
echo Source code backup has been restored.
echo 已恢复源码备份
sleep 0.5

while true; do
    echo "请选择你的源码目标:"
    echo "  1) TWRP"
    echo "  2) Orange Fox"
    read -p "请输入 1 或 2（直接回车返回菜单）: " choice
    case "$choice" in
        1)
            cp ./partition.cpp ../bootable/recovery/
            break
            ;;
        2)
            cp ./of/partition_of.cpp ../bootable/recovery/partition.cpp
            break
            ;;
        *)
            continue
            ;;
    esac
done

echo "done."
echo yue
exit 0