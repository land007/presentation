#!/bin/bash

# 国交信通智能船舶服务平台 - 演示文稿启动脚本

echo "======================================"
echo "  国交信通智能船舶服务平台演示"
echo "======================================"
echo ""

PRESENTATION_DIR="/home/ubuntu/project/gjxt-oa/presentation"
PORT=${1:-8000}

# 检查目录是否存在
if [ ! -d "$PRESENTATION_DIR" ]; then
    echo "错误：演示文稿目录不存在"
    exit 1
fi

# 检查文件是否存在
if [ ! -f "$PRESENTATION_DIR/index.html" ]; then
    echo "错误：index.html 文件不存在"
    exit 1
fi

echo "启动演示文稿服务器..."
echo "目录: $PRESENTATION_DIR"
echo "端口: $PORT"
echo ""
echo "访问地址："
echo "  本地: http://localhost:$PORT"
echo "  网络: http://$(hostname -I | awk '{print $1}'):$PORT"
echo ""
echo "按 Ctrl+C 停止服务器"
echo "======================================"
echo ""

cd "$PRESENTATION_DIR"
python3 -m http.server "$PORT"
