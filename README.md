# 重庆物联视听官网 - 快速启动指南

## 重要说明

由于 Strapi v5 项目结构复杂，**强烈建议使用官方 CLI 创建 CMS**。

---

## 快速启动步骤

### 1. 创建 Strapi CMS（使用官方 CLI）

```bash
# 切换到 Node.js v20
nvm use 20.19.4

# 在项目根目录执行
cd E:\wlst-www

# 创建新的 Strapi 项目
npx create-strapi-app@latest cms-official-website-new --quickstart

# 启动后会自动打开浏览器访问 http://localhost:1337/admin
```

### 2. 创建管理员账号

1. 访问 http://localhost:1337/admin
2. 填写邮箱、密码
3. 点击「开始使用」

### 3. 创建内容类型

在 Strapi 后台的 **Content-Type Builder** 中创建以下内容类型：

| 类型 | 说明 | 字段 |
|------|------|------|
| **Product** | 产品中心 | title, slug, excerpt, content, images, category, order |
| **Solution** | 解决方案 | title, slug, excerpt, content, coverImage, order |
| **Case** | 合作案例 | title, slug, client, location, content, images, order |
| **News** | 新闻资讯 | title, slug, excerpt, content, coverImage, category, publishedAt, order |
| **Category** | 分类 | name, slug, type(product/news), order |
| **Page** | 单页 | title, slug, content, metaTitle, metaDescription, coverImage |

### 4. 配置 API 权限

1. 进入 **Settings** > **Roles** > **Public**
2. 为所有内容类型勾选：`find`, `findOne`
3. 点击 **Save**

### 5. 添加内容

在后台添加产品、解决方案、案例、新闻等内容。

---

## 前端项目

前端已创建完成，连接 Strapi API：

```bash
cd frontend
npm run dev
# 访问 http://localhost:3000
```

**已创建的页面**:
- 首页 (/) - 展示解决方案、核心技术
- 产品中心 (/products)
- 解决方案 (/solutions)
- 合作案例 (/cases)
- 新闻资讯 (/news)
- 关于我们 (/about)
- 联系我们 (/contact)

**配置文件**: `frontend/.env.local`
```
NEXT_PUBLIC_STRAPI_URL=http://localhost:1337
```

---

## 完成后的效果

1. ✅ 在 Strapi 后台添加/编辑内容
2. ✅ 前端自动显示最新内容
3. ✅ 通过后台完全控制官网显示

---

## 文件说明

| 文件 | 说明 |
|------|------|
| `AGENTS.md` | 开发者指南 (代码规范、API 使用) |
| `README.md` | 本启动指南 |
| `frontend/` | Next.js 前端项目 |
| `cms-official-website/` | Strapi CMS (需用 CLI 重新创建) |
