#!/bin/bash

# 官网项目启动脚本

echo "======================================"
echo "   物联英卡官网 - 启动脚本"
echo "======================================"

# 检查 Node.js 版本
NODE_VERSION=$(node -v)
echo "当前 Node.js 版本：$NODE_VERSION"

if [[ ! $NODE_VERSION =~ ^v20 ]]; then
    echo "⚠️  警告：建议使用 Node.js v20.x"
    echo "   运行 nvm use 20.19.4 切换版本"
fi

echo ""
echo "启动方式："
echo ""
echo "1. 启动 Strapi CMS 后端:"
echo "   cd cms-official-website"
echo "   npm run develop"
echo "   访问：http://localhost:1337/admin"
echo ""
echo "2. 启动 Next.js 前端:"
echo "   cd frontend"
echo "   npm run dev"
echo "   访问：http://localhost:3000"
echo ""
echo "======================================"
