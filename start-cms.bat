@echo off
echo ======================================
echo   重庆物联视听官网 - 创建 CMS
echo ======================================
echo.
echo 请使用以下命令创建 Strapi CMS:
echo.
echo   1. 打开新的命令行窗口
echo   2. 运行：nvm use 20.19.4
echo   3. 运行：npx create-strapi-app@latest cms-official-website-new --quickstart
echo.
echo 创建完成后:
echo   1. 访问 http://localhost:1337/admin
echo   2. 创建管理员账号
echo   3. 创建内容类型 (Product, Solution, Case, News, Category, Page)
echo   4. 配置 API 权限 (Settings > Roles > Public)
echo   5. 添加内容
echo.
echo 按任意键继续...
pause >nul
