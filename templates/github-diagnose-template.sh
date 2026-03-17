#!/bin/bash
# GitHub诊断脚本模板
# 使用前请替换所有占位符

set -e

# 配置（请根据实际情况修改）
GITHUB_TOKEN="\${GITHUB_TOKEN:-YOUR_TOKEN_HERE}"
GITHUB_USER="\${GITHUB_USER:-YOUR_USERNAME_HERE}"
REPO_NAME="\${REPO_NAME:-your-repo-name}"

echo "=== GitHub系统诊断 ==="
echo "时间: \$(date)"
echo ""

# 1. 检查基本连接
echo "1. 检查GitHub连接..."
ping -c 1 github.com >/dev/null 2>&1 && echo "✅ GitHub可访问" || echo "❌ GitHub无法访问"

# 2. 检查Token权限
echo "2. 检查Token权限..."
token_info=\$(curl -s -H "Authorization: token \$GITHUB_TOKEN" \\
  https://api.github.com/user 2>/dev/null || echo "{}")

if echo "\$token_info" | jq -e '.login' >/dev/null 2>&1; then
    user=\$(echo "\$token_info" | jq -r '.login')
    echo "✅ Token有效，用户: \$user"
else
    echo "❌ Token无效或权限不足"
    echo "响应: \$token_info"
fi

# 3. 检查SSH访问
echo "3. 检查SSH访问..."
ssh_output=\$(ssh -T git@github.com 2>&1)
if echo "\$ssh_output" | grep -q "successfully authenticated"; then
    echo "✅ SSH认证成功"
else
    echo "❌ SSH认证失败"
    echo "输出: \$ssh_output"
fi

# 4. 检查仓库状态
echo "4. 检查仓库状态..."
repo_status=\$(curl -s https://api.github.com/repos/\$GITHUB_USER/\$REPO_NAME 2>/dev/null || echo "{}")

if echo "\$repo_status" | jq -e '.name' >/dev/null 2>&1; then
    repo_name=\$(echo "\$repo_status" | jq -r '.name')
    is_private=\$(echo "\$repo_status" | jq -r '.private')
    echo "✅ 仓库存在: \$repo_name (\$( [ "\$is_private" = "true" ] && echo "私有" || echo "公开" ))"
else
    echo "❌ 仓库不存在或无法访问"
fi

echo ""
echo "=== 诊断完成 ==="
echo "建议根据诊断结果选择合适的认证方案"
