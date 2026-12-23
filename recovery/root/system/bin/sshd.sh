#!/system/bin/sh

while true; do
    echo "是否启动 sshd？请选择 1 或者 2（直接回车默认 1）。"
    echo "1) 不启动（默认）"
    echo "2) 启动 sshd"
    printf "请选择 [1/2，默认 1]: "
    read choice

    case "$choice" in
        ""|1)
            echo "不启动 sshd，退出。"
            exit 0
            ;;
        2)
            echo "正在启动 sshd..."
            start sshd
            exit $?
            ;;
        *)
            echo "无效选择：$choice，请输入 1 或 2。"
            echo
            ;;
    esac
done