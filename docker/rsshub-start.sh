#!/bin/bash
# RSSHub 启动脚本

echo "正在启动 RSSHub..."

# 检查是否已安装
if [ ! -d "$HOME/rsshub/node_modules/rsshub" ]; then
    echo "RSSHub 未安装，正在安装..."
    mkdir -p ~/rsshub
    cd ~/rsshub
    npm install rsshub
fi

# 启动 RSSHub
cd ~/rsshub
npx rsshub start

echo "RSSHub 已启动，访问地址：http://localhost:1200"
echo "按 Ctrl+C 停止"
