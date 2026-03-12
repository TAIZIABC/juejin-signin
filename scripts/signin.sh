#!/bin/bash

# 掘金自动签到脚本
# 使用 playwright-cli 完成掘金网站签到

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../../.." && pwd)"

# 默认登录状态文件路径，也支持通过参数传入
DEFAULT_AUTH_FILE="$PROJECT_ROOT/juejin-auth.json"
AUTH_FILE="${1:-$DEFAULT_AUTH_FILE}"

echo "🚀 开始掘金签到..."

# 检查 playwright-cli 是否已安装
if ! command -v playwright-cli &> /dev/null; then
    echo "❌ 错误: playwright-cli 未安装"
    echo "   请运行: npm install -g @playwright/cli@latest"
    exit 1
fi

# 检查登录状态文件是否存在
if [ ! -f "$AUTH_FILE" ]; then
    echo "❌ 错误: 登录状态文件不存在: $AUTH_FILE"
    echo ""
    echo "💡 首次使用需要生成登录状态文件，请执行以下步骤："
    echo "   1. 打开浏览器: playwright-cli open --persistent --headed 'https://juejin.cn/'"
    echo "   2. 在浏览器中完成登录"
    echo "   3. 保存登录状态: playwright-cli state-save juejin-auth.json"
    echo "   4. 关闭浏览器: playwright-cli close"
    echo ""
    echo "📍 使用自定义登录文件: bash $0 /path/to/your/auth.json"
    exit 1
fi

echo "📂 使用登录状态文件: $AUTH_FILE"

# 打开浏览器
echo "🌐 打开浏览器..."
playwright-cli open 'https://juejin.cn/' > /dev/null 2>&1

# 加载登录状态
echo "🔑 加载登录状态..."
playwright-cli state-load "$AUTH_FILE" > /dev/null 2>&1

# 导航到签到页面
echo "📍 导航到签到页面..."
playwright-cli goto 'https://juejin.cn/user/center' > /dev/null 2>&1

# 获取页面快照以查找签到按钮
echo "🔍 查找签到按钮..."
playwright-cli snapshot --filename=.playwright-cli/signin-snapshot.yaml > /dev/null 2>&1

# 点击签到按钮
echo "✅ 点击签到按钮..."
playwright-cli click 'e294' > /dev/null 2>&1 || playwright-cli click "立即签到" > /dev/null 2>&1

# 等待片刻让签到完成
sleep 2

# 获取结果
echo "📸 获取签到结果..."
playwright-cli snapshot --filename=.playwright-cli/signin-result.yaml > /dev/null 2>&1

# 检查签到是否成功
if grep -q "签到成功" .playwright-cli/signin-result.yaml 2>/dev/null; then
    echo "🎉 签到成功！"
    # 提取矿石数量
    MINERALS=$(grep -o "[0-9]\+ 矿石" .playwright-cli/signin-result.yaml | head -1)
    if [ -n "$MINERALS" ]; then
        echo "   获得: $MINERALS"
    fi
else
    echo "⚠️  签到可能已完成或遇到问题，请手动检查"
fi

# 关闭浏览器
echo "🔒 关闭浏览器..."
playwright-cli close > /dev/null 2>&1

echo "✨ 签到流程完成"
