# AGENTS.md - 项目开发指南

## 项目概述

本项目使用 **Strapi 5 (无头 CMS)** + **Next.js 15 (前端)** 搭建企业官网。

**公司名称**: 重庆物联视听

**参考网站**:
- 界面设计：https://www.510link.com/
- 产品内容：http://www.hearwild.com/

## 目录结构

```
E:\wlst-www/
├── cms-official-website/    # Strapi 后端 (CMS)
│   ├── config/              # 配置文件
│   ├── src/
│   │   ├── api/             # API 内容类型
│   │   │   ├── product/     # 产品
│   │   │   ├── solution/    # 解决方案
│   │   │   ├── case/        # 合作案例
│   │   │   ├── news/        # 新闻
│   │   │   ├── category/    # 分类
│   │   │   └── page/        # 单页
│   │   ├── components/      # 可复用组件
│   │   └── index.js
│   └── package.json
│
└── frontend/                # Next.js 前端
    ├── app/
    │   ├── components/      # React 组件
    │   ├── lib/             # 工具库 (Strapi API 客户端)
    │   ├── types/           # TypeScript 类型
    │   ├── layout.tsx       # 根布局
    │   └── page.tsx         # 首页
    ├── .env.local           # 环境变量
    └── package.json
```

## 启动说明

### 环境准备

1. **切换 Node.js 版本** (必须使用 v20.x)
```bash
nvm use 20.19.4
```

2. **确认 npm 可用**
```bash
npm -v
```

### 启动后端 (Strapi CMS)

**方式一：使用启动脚本**
```bash
start-cms.bat
```

**方式二：手动启动**
```bash
cd cms-official-website
npm run develop
```

启动成功后访问：
- CMS 管理后台：http://localhost:1337/admin
- API 地址：http://localhost:1337/api

**首次使用**:
1. 访问 http://localhost:1337/admin
2. 创建管理员账号 (邮箱、密码)
3. 配置 API 权限：Settings > Roles > Public
4. 为所有内容类型勾选 `find` 和 `findOne` 权限
5. 点击 Save 保存

### 启动前端 (Next.js)

**方式一：使用启动脚本**
```bash
start-frontend.bat
```

**方式二：手动启动**
```bash
cd frontend
npm run dev
```

启动成功后访问：
- 前端网站：http://localhost:3000

### 同时启动 (推荐)

打开两个终端窗口：

**终端 1 - 后端**:
```bash
nvm use 20.19.4
cd cms-official-website
npm run develop
```

**终端 2 - 前端**:
```bash
cd frontend
npm run dev
```

### 停止服务

- 按 `Ctrl + C` 停止当前运行的服务

### 生产构建

**构建后端**:
```bash
cd cms-official-website
npm run build
npm start
```

**构建前端**:
```bash
cd frontend
npm run build
npm start
```

## 开发环境要求

- **Node.js**: v20.x (使用 `nvm use 20.19.4` 切换)
- **npm**: v10+

## 启动命令

### 启动 Strapi 后端 (CMS)
```bash
cd cms-official-website
npm run develop
# 访问 http://localhost:1337/admin
# 首次启动需要创建管理员账号
```

### 启动 Next.js 前端
```bash
cd frontend
npm run dev
# 访问 http://localhost:3000
```

### 生产构建
```bash
# 构建 Strapi
cd cms-official-website
npm run build
npm start

# 构建 Next.js
cd frontend
npm run build
npm start
```

## Strapi 内容类型

| 类型 | 路径 | 说明 |
|------|------|------|
| Product | `/api/products` | 产品中心 (森林防火、生物多样性保护等设备) |
| Solution | `/api/solutions` | 解决方案 (智慧林场、自然保护区、湿地等) |
| Case | `/api/cases` | 合作案例 (客户项目展示) |
| News | `/api/news` | 新闻资讯 (公司动态、行业资讯) |
| Category | `/api/categories` | 分类管理 |
| Page | `/api/pages` | 单页 (关于、联系等) |

## Strapi API 使用

```typescript
import { strapi } from './lib/strapi';

// 获取产品列表
const products = await strapi.products({ limit: 10 });

// 获取单个产品
const product = await strapi.product('product-slug');

// 获取解决方案
const solutions = await strapi.solutions();

// 获取新闻
const news = await strapi.news({ category: 'company-news', limit: 5 });

// 获取分类
const categories = await strapi.categories('product');

// 获取单页
const page = await strapi.page('about');

// 获取媒体 URL
const imageUrl = strapi.getMediaUrl(media.url);
```

## 代码风格规范

### TypeScript
- 使用 TypeScript 严格模式
- 所有组件和函数必须定义类型
- 使用 interface 定义数据结构
- 避免使用 `any`，使用 `unknown` 或具体类型

### 命名约定
- 文件/文件夹：kebab-case (如 `header-component.tsx`)
- 组件：PascalCase (如 `Header`, `ProductCard`)
- 函数/变量：camelCase (如 `fetchProducts`, `isLoading`)
- 常量：UPPER_SNAKE_CASE (如 `STRAPI_URL`, `API_KEY`)
- 类型/接口：PascalCase (如 `Product`, `StrapiResponse`)

### 导入顺序
1. React/Next.js 核心
2. 第三方库
3. 本地组件
4. 工具/类型

```typescript
import Link from 'next/link';
import { useState } from 'react';
import axios from 'axios';
import Header from './components/ui/Header';
import { strapi } from './lib/strapi';
import type { Product } from './types';
```

### 组件规范
- 使用函数组件 + Hooks
- 使用 `'use client'` 标记客户端组件
- 服务端组件默认，仅在需要交互时使用客户端组件
- 组件文件与组件同名

### CSS/Tailwind
- 使用 Tailwind CSS 原子类
- 响应式断点：`sm:`, `md:`, `lg:`, `xl:`
- 颜色使用语义化类名 (如 `text-primary`, `bg-secondary`)

### 错误处理
```typescript
try {
  const data = await strapi.products();
} catch (error) {
  console.error('Failed to fetch products:', error);
  // 显示错误提示或 fallback UI
}
```

## Strapi 管理后台

### 首次设置
1. 启动 Strapi: `npm run develop`
2. 访问 http://localhost:1337/admin
3. 创建管理员账号
4. 在「设置」>「角色」中开放 API 权限 (Public 角色)

### API 权限配置
进入 Strapi 后台:
1. Settings > Roles > Public
2. 为每个内容类型勾选: `find`, `findOne`
3. 保存

## 环境变量

### frontend/.env.local
```
NEXT_PUBLIC_STRAPI_URL=http://localhost:1337
```

## 新增页面步骤

1. 在 `frontend/app/` 创建路由目录 (如 `products/`)
2. 创建 `page.tsx` 文件
3. 使用 `strapi` 客户端获取数据
4. 添加导航链接到 `Header.tsx`

## 新增内容类型步骤

1. 在 `cms-official-website/src/api/` 创建目录
2. 添加 `content-types/xxx/schema.json`
3. 重启 Strapi 自动生成 API
4. 在后台配置权限
5. 更新前端 types 和 API 客户端

## 部署建议

- **Vercel**: 部署 Next.js 前端
- **Railway/Render**: 部署 Strapi 后端
- **数据库**: 生产环境使用 PostgreSQL 替代 SQLite

## 快速启动脚本

项目根目录提供以下启动脚本：

| 脚本 | 说明 |
|------|------|
| `start-cms.bat` | 启动 Strapi CMS 后端 |
| `start-frontend.bat` | 启动 Next.js 前端 |
| `start.sh` | 显示启动说明 (Linux/Mac) |

## 常见问题

### Strapi 启动失败
```bash
# 清理缓存
rm -rf .strapi
rm -rf node_modules
npm install
```

### 前端无法连接后端
1. 确认 Strapi 已启动
2. 检查 `.env.local` 中 `NEXT_PUBLIC_STRAPI_URL`
3. 检查 CORS 配置

### 图片无法加载
1. 在 Strapi 后台设置图片为公开
2. 检查 `next.config.ts` 中 `images.remotePatterns`

## 参考资源

- [Strapi 文档](https://docs.strapi.io/)
- [Next.js 文档](https://nextjs.org/docs)
- [Tailwind CSS](https://tailwindcss.com/docs)
