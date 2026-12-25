## 酷比魔方 iPlay50 Pro（_T1030M_）
## Recovery 设备树（TWRP）

## 设备规格 悦啊

设备                    | 酷比魔方 iPlay50 Pro
-----------------------:|:-----------------------------------------
SoC（芯片）             | 联发科 Helio G99（mt6789）
CPU                     | 八核（2×2.2 GHz Cortex-A76 + 6×2.0 GHz Cortex-A55）
GPU                     | Mali-G57 MC2
内存                    | 8 GB RAM
存储                    | 256/128 GB（UFS 2.1）
MicroSD                 | microSDXC（独立卡槽）
出厂安卓版本            | 13.0
电池                    | 6000 mAh，不可拆卸(有人说是6200，有人说是3000)
屏幕                    | 1200 × 2000 像素，10.4 英寸，60Hz
摄像头                  | 后置 800 万像素；前置 500 万像素

## 设备图片

![ Alldocube iPlay50 Pro ](https://www.51cube.com/wp-content/uploads/2023/08/1701670778-iplay50promax-thum.png "Alldocube iPlay50 Pro")

## 说明

联咏触摸屏设备的触摸补丁是由酷安FUTA_NARI制作[酷安](http://www.coolapk.com/u/21251652)


128 GBNT36523触摸设备在recovery下会无法触摸
NVT-ts nvt_driver_init 2565: tp not use except normal or factory or alarm
检测是否在正常或者工厂模式，否则驱动不触发probe，直接退出
bootmode: 0x2（Recovery 模式）下直接拦截返回 0，未注册输入设备。
解决方案是修改文件偏移 0x02BCF8 处 4 字节，将 68 0A 40 B9 改为 ARM64 无条件跳转 b +0x20（08 00 00 14），跳过 Recovery 模式拦截并直接进入驱动注册，已经修改的驱动文件已经包含在此设备树


警告：刷了米系，MIUI，澎湃os的用户不要刷入此TWRP有可能会导致数据被格式化或者加密密钥损坏或者无法解密，不开机等等

喜报：安全补丁自识别功能已在V3加入，以后不需要查看你设备的安全补丁版本是否为2024 1月1日了，twrp会通过我自己的`keydate`工具自动识别出安全补丁版本级别。只要你data，metadata分区未损坏都可以，即使super损坏，你知道锁屏密码的情况下，仍然能抢救出你的宝贵的数据，而不需要查看安全补丁版本级别
酷安这篇帖子已经不用参考，除非你用的是老版本TWRP。如果是老版本，请尽快升级到第三版[酷安-修改你的安全补丁(该帖已无参考性)](https://www.coolapk.com/feed/75328458?s=YjA4ZGJiMGExOTM5NDcxZzZiMGIwNDQ0ega1591)

keydate源码还有工作原理，请移步到keydate-gen分支

修复Fastbootd进去之后USB无响应，需要先切换到ADB再切换回来的问题，目前进入Fastbootd等待5秒之后就可以直接联机






## 功能


能用的情况：

- [x] ADB
- [x] 显示
- [x] Fastbootd正常 已测试刷入分区完全正常
- [x] MTP
- [x] Sideload
- [x] USB OTG
- [x] TWRP 刷机
- [x] USB 鼠标
- [x] USB 键盘
- [x] USB 大容量存储模式
- [x] 外置 TF 卡读写
- [x] U 盘读写
- [x] 触摸
- [x] 分辨率
- [x] 电量显示
- [x] MTK PE 2.0 快充
- [x] CPU 温度显示
- [x] bootctrl
- [x] 设备系统正常启动
- [x] 用户 0 的 data 能正常解密
- [x] 关机
- [x] 128 GB联咏触摸屏已测试正常
- [x] 安全补丁级别自识别
- [x] TypeC接口耳机播放音频
- [x] USB声卡输出音频
- [x] WiFi联网
- [x] ssh
- [x] sshd
- [x] 无线adb
- [x] 纯文本浏览器
- [x] adb Fastboot电脑端，反向调试和刷机



## 图片

![解密成功照片](images/decrypt.jpg)






触摸补丁使用了[点击查看链接](https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch)

这twrp只认中国版刷机包 20240328 版本。国际版刷上去，要么开不了机，要么解不了密；想要解密，自己去刷国内版。

目前WiFi功能已实现，自己准备你的wpa.conf，放到sdcard或者/data，进入recovery之后解密data，在终端中输入
```
wpa
```
如果没有报错的话，就自动联网成功，如果是你把那个配置文件放到了/sdcard，那就终端中输入`wpa-sd`，联网只要没有什么报错，紧接着就直接回车，自动配置IP地址，然后他会问你是否启动sshd，启动的话你需要会用，默认是不启动的输入2回车就启动，

想要电脑连接recovery的话，首先设备端连上WiFi之后，确保sshd启动了，然后在twrp终端中输入`ifconfig`然后找到wlan0查看第一个IP地址，记下来IP之后，电脑和设备连接的同一个路由器，确保这个。的情况下，电脑终端里输入
```
ssh 平板的IP -p 5252
```
第一次连接需要输入yes，然后就可以进入shell，TWRP连接电脑ssh把这个步骤反过来即可

网络ADB连接方式是首先连上网，插入数据线，确保电脑上连接平板，然后终端里输入

```
adb tcpip 8888
```
端口号可以设成任意四位数，这时候，拔掉数据线，电脑终端里输入

```
adb connect 你的IP:8888
```
然后无需数据线即可连接,同样，在这种情况下也可以进入sideload，实现无线卡刷，目前无线fastbootd正在研究当中，ADB想要断开连接的话就在终端里输入
```
adb disconnect 你的IP加你的端口号
```




作者 QQ：3091329694
电报 Telegram：[电报](t.me/debian8886)
酷安：[酷安主页](http://www.coolapk.com/u/26449009)

目前第四版的部分内容已合入设备树

## 编译
### TWRP

运行 `source build/envsetup.sh` 以后，脚本会自动 patch 您的源码，若要还原的话请看 Restore 分支。

After running `source build/envsetup.sh`, the script will automatically patch your source tree. To revert, see the Restore branch.

克隆源码：

```
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
```

同步源码：

```
repo sync -c -f -j8
```

`悦啊~`


进入源码目录：

```
cd <source-dir>
```

加载编译环境(注：禁止使用. build/envsetup.sh,否则会让机魂以为你偷懒，随机给你报错)：注意运行这个命令后，源码有些地方将被覆盖，如需还原，请看Restore分支

```
source build/envsetup.sh
```

选择你的构建目标：

```
lunch twrp_T1030M-eng
```

开始编译：

```
make vendorbootimage -jN
```
