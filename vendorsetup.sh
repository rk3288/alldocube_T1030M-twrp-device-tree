cp device/alldocube/T1030M/events.cpp bootable/recovery/minuitwrp/
cp device/alldocube/T1030M/KeyUtil.cpp system/vold/
cp device/alldocube/T1030M/FsCrypt.cpp system/vold/
cp device/alldocube/T1030M/fs_mgr.cpp system/core/fs_mgr/

while true; do
    echo "请选择你的构建目标"
    echo "1. TWRP"
    echo "2. Orange Fox"
    read choice
    case $choice in
        1)
            cp device/alldocube/T1030M/partition.cpp bootable/recovery/
            break
            ;;
        2)
            cp device/alldocube/T1030M/of/partition_of.cpp bootable/recovery/partition.cpp
            cp device/alldocube/T1030M/images/maintainer.png bootable/recovery/gui/theme/portrait_hdpi/images/Default/About/
            export OF_MAINTAINER="Debian233"
            export FOX_MAINTAINER_PATCH_VERSION=1
            export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1
            export OF_NO_MIUI_PATCH_WARNING=1
            export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
            export OF_STATUS_H=48
            export OF_SCREEN_H=2000
            export FOX_VIRTUAL_AB_DEVICE=1
            export FOX_VARIANT="by_Debian233_ofrp_V1"
            export OF_FLASHLIGHT_ENABLE=0
            export FOX_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL=0
            export OF_NO_REFLASH_CURRENT_ORANGEFOX=1
            export FOX_DELETE_AROMAFM=1
            export FOX_USE_LZ4_BINARY=1
            export FOX_USE_XZ_UTILS=1
            export FOX_USE_ZSTD_BINARY=1
            export OF_ENABLE_ALL_PARTITION_TOOLS=1
            export FOX_BUILD_TYPE="Beta"
            break
            ;;
    esac
done

sleep 0.5





echo 源码已被覆盖，若还原请使用Restore分支
echo The source code has been overwritten. To restore it, please use the Restore branch
echo 触摸屏补丁使用了@rtyutechstudio的https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch.git
echo "The touchscreen patch is already in use @rtyutechstudio https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch.git"

echo "done."