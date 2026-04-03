# RSSHub 部署指南

## 快速开始

### 1. 安装 RSSHub

```bash
# 创建目录
mkdir -p ~/rsshub
cd ~/rsshub

# 克隆 RSSHub 仓库
git clone https://github.com/DIYgod/RSSHub.git .

# 安装依赖
npm install --legacy-peer-deps

# 构建
npm run build
```

### 2. 启动 RSSHub

```bash
cd ~/rsshub
npm start
```

启动成功后会显示：
```
info: 🎉 RSSHub is running on port 1200! Cheers!
```

### 3. 验证安装

访问以下地址测试：
- http://localhost:1200 - RSSHub 首页

### 4. 配置 TrendRadar

TrendRadar 已配置使用以下香港新闻 RSS 源：

#### ✅ 已启用的源
| 数据源 | RSS 地址 | 状态 |
|--------|---------|------|
| 香港电台新闻 | https://rthk.hk/rthk/news/rss/c_expressnews_clocal.xml | ✅ 工作正常 |
| 香港免费新闻 | https://www.hongkongfp.com/feed/ | ✅ 工作正常 |

#### ❌ 已禁用的源
| 数据源 | 原因 |
|--------|------|
| 澳门日报 | 404 错误，RSS 链接失效 |
| 香港政府新闻网 | RSS 格式不兼容 |
| 港交所新闻 | RSS 格式不兼容 |
| 微信公众号 RSS | 需要 Cookie 配置 |

### 5. 运行 TrendRadar

```bash
cd /Users/abbydu/trendnews/TrendRadar
python3 -m trendradar
```

## 开机自启动（可选）

### macOS 使用 launchd

创建启动脚本：
```bash
cat > ~/rsshub-start.sh << 'EOF'
#!/bin/bash
cd ~/rsshub
npm start
EOF

chmod +x ~/rsshub-start.sh
```

创建 launchd 配置：
```bash
cat > ~/Library/LaunchAgents/com.rsshub.daemon.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.rsshub.daemon</string>
    <key>ProgramArguments</key>
    <array>
        <string>/Users/abbydu/rsshub-start.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>WorkingDirectory</key>
    <string>/Users/abbydu/rsshub</string>
</dict>
</plist>
EOF

# 加载配置
launchctl load ~/Library/LaunchAgents/com.rsshub.daemon.plist
```

## 微信公众号 RSS 配置（可选）

微信公众号 RSS 需要 Cookie 才能访问。配置方法：

1. 获取微信公众号 Cookie（浏览器开发者工具）
2. 设置环境变量：
```bash
export WECHATMP_TOKEN=your_token_here
```

3. 在 config.yaml 中启用对应的公众号源

## 故障排除

### RSSHub 无法启动
```bash
# 检查 Node.js 版本
node --version

# 重新安装
cd ~/rsshub
rm -rf node_modules package-lock.json
git pull
npm install --legacy-peer-deps
npm run build
```

### 端口冲突
如果 1200 端口被占用，修改端口：
```bash
PORT=1201 npm start
```

## 资源

- RSSHub 官方文档：https://docs.rsshub.app
- RSSHub GitHub：https://github.com/DIYgod/RSSHub
- RSSHub 路由大全：https://docs.rsshub.app/routes
