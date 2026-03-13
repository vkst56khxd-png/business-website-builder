#!/bin/bash
# deploy-to-github.sh - 部署网站到 GitHub Pages
# 用法: bash deploy-to-github.sh <仓库名> [网站目录]

set -e

REPO_NAME=$1
SITE_DIR=${2:-.}

if [ -z "$REPO_NAME" ]; then
    echo "❌ 错误: 请提供仓库名"
    echo "用法: bash deploy-to-github.sh <仓库名> [网站目录]"
    exit 1
fi

echo "🚀 开始部署到 GitHub Pages..."
echo "📁 仓库名: $REPO_NAME"
echo "📂 网站目录: $SITE_DIR"

# 检查 gh CLI
echo "🔍 检查 GitHub CLI..."
if ! command -v gh &> /dev/null; then
    echo "❌ 未安装 GitHub CLI (gh)"
    echo "请安装: https://cli.github.com/"
    exit 1
fi

# 检查登录状态
echo "🔍 检查 GitHub 登录状态..."
if ! gh auth status &> /dev/null; then
    echo "❌ 未登录 GitHub"
    echo "请运行: gh auth login"
    exit 1
fi

# 获取用户名
USERNAME=$(gh api user -q '.login')
echo "👤 GitHub 用户: $USERNAME"

# 进入网站目录
cd "$SITE_DIR"

# 检查是否已有 git 仓库
if [ -d ".git" ]; then
    echo "⚠️  检测到已有 git 仓库"
    read -p "是否重新初始化? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf .git
    fi
fi

# 初始化 git 仓库
echo "📦 初始化 git 仓库..."
git init
git add .
git commit -m "Initial commit: $(date '+%Y-%m-%d %H:%M:%S')"

# 创建/关联 GitHub 仓库
echo "📤 创建 GitHub 仓库..."
if gh repo view "$USERNAME/$REPO_NAME" &> /dev/null; then
    echo "⚠️  仓库已存在，使用现有仓库"
    git remote add origin "https://github.com/$USERNAME/$REPO_NAME.git" 2>/dev/null || true
else
    gh repo create "$REPO_NAME" --public --source=. --push
fi

# 推送到 GitHub
echo "📤 推送到 GitHub..."
git branch -M main
git push -u origin main --force

# 启用 GitHub Pages
echo "🌐 启用 GitHub Pages..."
gh api "repos/$USERNAME/$REPO_NAME/pages" --method POST \
    -f source.branch=main \
    -f source.path=/ 2>/dev/null || echo "⚠️  Pages 可能已启用"

# 输出访问链接
echo ""
echo "✅ 部署完成！"
echo ""
echo "🔗 访问链接: https://$USERNAME.github.io/$REPO_NAME/"
echo ""
echo "⏱️  等待 1-5 分钟后即可访问"
echo "📊 仓库地址: https://github.com/$USERNAME/$REPO_NAME"
