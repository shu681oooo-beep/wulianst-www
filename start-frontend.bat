@echo off
echo ======================================
echo   重庆物联视听官网 - 启动前端
echo ======================================
echo.
echo 前端已创建，连接 Strapi CMS 后端
echo.
echo 已创建的页面:
echo   - 首页 (/)
echo   - 产品中心 (/products)
echo   - 解决方案 (/solutions)
echo   - 合作案例 (/cases)
echo   - 新闻资讯 (/news)
echo   - 关于我们 (/about)
echo   - 联系我们 (/contact)
echo.
echo 后端地址：http://localhost:1337
echo 前端地址：http://localhost:3000
echo.

cd frontend
npm run dev
