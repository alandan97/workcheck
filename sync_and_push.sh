#!/bin/bash
# 定时同步 GitHub 数据到网站目录

echo "========================================"
echo "🔄 同步 GitHub 数据到网站"
echo "⏰ $(date '+%Y-%m-%d %H:%M:%S')"
echo "========================================"

cd /root/.openclaw/workspace

# 运行同步脚本
python3 sync_data_to_site.py

# 提交到网站仓库
cd wenchang-site
git add -A
git commit -m "自动同步数据: $(date '+%Y-%m-%d %H:%M:%S')"
git push origin main

echo "========================================"
echo "✅ 同步完成"
echo "========================================"
