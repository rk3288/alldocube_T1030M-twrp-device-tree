#!/system/bin/sh

while true; do
    echo "如果确认网络连接没有报错，请按 1 或者直接回车；如果连接报错，请按 2。"
    echo "1) 运行dhcp"
    echo "2) 退出"
    printf "请选择 [1/2，默认 1]: "
    read choice

    case "$choice" in
        ""|1)
            echo "正在运行dhcp..."
            dhcp
            exit $?
            ;;
        2)
            echo "退出。"
            exit 0
            ;;
        *)
            echo "无效选择：$choice，请输入 1 或 2。"
            echo
            ;;
    esac
done