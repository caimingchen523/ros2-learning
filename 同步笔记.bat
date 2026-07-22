@echo off
chcp 65001
echo 正在把笔记同步到 GitHub...
cd /d D:\ros2-learning
git add .
git commit -m "Auto update notes"
git push
echo ============================
echo 同步成功！按任意键关闭窗口。
pause