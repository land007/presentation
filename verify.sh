#!/bin/bash

# 演示文稿验证脚本

echo "======================================"
echo "  演示文稿验证"
echo "======================================"
echo ""

PRESENTATION_DIR="/home/ubuntu/project/gjxt-oa/presentation"

# 检查文件
echo "检查文件..."
files=(
    "index.html"
    "README.md"
    "QUICK_START.md"
    "serve.sh"
)

for file in "${files[@]}"; do
    if [ -f "$PRESENTATION_DIR/$file" ]; then
        echo "✓ $file"
    else
        echo "✗ $file - 文件缺失"
    fi
done

echo ""

# 检查 HTML 内容
echo "验证 HTML 内容..."
html_file="$PRESENTATION_DIR/index.html"

# 检查幻灯片数量
slide_count=$(grep -c '<div class="slide' "$html_file")
echo "幻灯片数量: $slide_count (预期: 7)"

# 检查关键元素
checks=(
    "系统能做什么"
    "怎么使用"
    "多种登录方式"
    "用户名密码"
    "微信公众号"
    "企业微信"
    "宝船网"
    "实际应用案例"
    "系统价值"
    "未来规划"
)

for check in "${checks[@]}"; do
    if grep -q "$check" "$html_file"; then
        echo "✓ 包含: $check"
    else
        echo "✗ 缺失: $check"
    fi
done

echo ""
echo "======================================"
echo "  验证完成"
echo "======================================"
echo ""
echo "启动演示："
echo "  ./serve.sh"
echo ""
echo "或直接打开："
echo "  xdg-open $PRESENTATION_DIR/index.html"
echo ""
