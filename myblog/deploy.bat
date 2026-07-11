@echo off
echo === Hexo 部署脚本 ===
echo 1. 清理旧文件...
hexo clean

echo 2. 生成静态文件...
hexo generate

echo 3. 部署到 Nginx 服务器...
scp -P 2222 -r public\* vboxuser@localhost:/var/www/html/

echo 4. 设置权限...
ssh -p 2222 vboxuser@localhost "sudo chown -R www-data:www-data /var/www/html && sudo chmod -R 755 /var/www/html"

echo === 部署完成 ===
pause