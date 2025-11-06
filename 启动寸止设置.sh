#!/bin/bash

# 寸止 MCP 设置界面启动脚本
# 使用方法: bash 启动寸止设置.sh

echo "=========================================="
echo "寸止 MCP - 智能代码审查工具"
echo "=========================================="
echo ""

# 设置 PATH
export PATH="$PATH:/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)"

# 检查可执行文件
if [ ! -f "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/等一下" ]; then
    echo "❌ 错误: 找不到寸止可执行文件"
    echo "   请确保已正确解压 cunzhi-cli"
    exit 1
fi

echo "🚀 启动寸止设置界面..."
echo ""

# 启动设置界面
cd "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)"
./等一下

echo ""
echo "=========================================="
echo "✅ 设置完成!"
echo "=========================================="

