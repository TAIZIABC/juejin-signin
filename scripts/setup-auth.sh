#!/bin/bash

# 掘金登录状态生成助手
# 帮助用户生成登录状态文件

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../../.." && pwd)"
OUTPUT_FILE="${1:-$PROJECT_ROOT/juejin-auth.json}"

echo "🔑 掘金登录状态生成助手"
echo "================================"
echo ""

# 检查 playwright-cli 是否已安装
if ! command -v playwright-cli &> /dev/null; then
    echo "❌ 错误: playwright-cli 未安装"
    echo "   请运行: npm install -g @playwright/cli@latest"
    exit 1
fi

echo "📋 准备生成登录状态文件..."
echo "📍 输出文件: $OUTPUT_FILE"
echo ""
echo "📝 请按照以下步骤操作："
echo ""
echo "1. 浏览器将自动打开掘金网站"
echo "2. 请在浏览器中完成登录"
echo "3. 登录成功后，按回车键继续"
echo "4. 脚本将自动保存登录状态"
echo ""

# 检查输出文件是否已存在
if [ -f "$OUTPUT_FILE" ]; then
    echo "⚠️  警告: 登录状态文件已存在: $OUTPUT_FILE"
    read -p "是否覆盖？(y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ 操作已取消"
        exit 1
    fi
fi

# 打开浏览器
echo "🌐 打开浏览器..."
playwright-cli open --persistent --headed 'https://juejin.cn/'

echo ""
read -p "✅ 登录完成后，请按回车键继续..."

# 保存登录状态
echo ""
echo "💾 保存登录状态..."
playwright-cli state-save "$OUTPUT_FILE"

# 关闭浏览器
echo "🔒 关闭浏览器..."
playwright-cli close

echo ""
echo "✅ 登录状态已保存到: $OUTPUT_FILE"
echo ""
echo "🎉 现在您可以使用签到脚本了："
echo "   bash .codebuddy/skills/juejin-signin/scripts/signin.sh"
echo ""
echo "⚠️  重要提示："
echo "   - 请勿将此文件分享给他人"
echo "   - 请勿将此文件提交到版本控制系统"
echo "   - 建议将 juejin-auth.json 添加到 .gitignore"
