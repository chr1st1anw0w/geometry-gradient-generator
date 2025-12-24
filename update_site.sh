#!/bin/bash

# 設定來源檔案 (您正在編輯的檔案)
SOURCE_FILE="index.html"
# 設定目標資料夾 (連接 GitHub 的資料夾)
DEPLOY_DIR="vercel-deploy"
# 提交訊息
COMMIT_MSG="Update site: $(date '+%Y-%m-%d %H:%M:%S')"

echo "========================================"
echo "   🚀 幾何漸層生成器 - 更新小幫手"
echo "========================================"

# 1. 同步檔案
echo "1️⃣  正在同步最新檔案..."
if [ -f "$SOURCE_FILE" ]; then
    cp "$SOURCE_FILE" "$DEPLOY_DIR/index.html"
    echo "   ✅ 已將 $SOURCE_FILE 複製到 $DEPLOY_DIR/index.html"
else
    echo "   ❌ 找不到來源檔案: $SOURCE_FILE"
    exit 1
fi

# 進入部署資料夾
cd "$DEPLOY_DIR" || exit

# 2. 檢查 Git 狀態
if git diff --quiet && git diff --staged --quiet; then
    echo "   ✨ 沒有偵測到任何變更，GitHub 已是最新狀態。"
    exit 0
fi

echo "   📝 偵測到以下變更："
git status --short

echo ""
echo "----------------------------------------"
echo "2️⃣  更新 GitHub (儲存程式碼)"
echo "----------------------------------------"
echo "注意：推送到 GitHub 通常會觸發 Vercel 自動部署。"
read -p "❓ 是否要提交並推送到 GitHub? (y/n) " confirm_github

if [[ "$confirm_github" == "y" || "$confirm_github" == "Y" ]]; then
    git add .
    git commit -m "$COMMIT_MSG"
    git push origin main
    echo "   ✅ GitHub 更新成功！"
else
    echo "   🚫 操作已取消。"
    exit 0
fi

echo ""
echo "----------------------------------------"
echo "3️⃣  Vercel 部署狀態"
echo "----------------------------------------"
echo "由於您剛剛更新了 GitHub，Vercel 應該正在自動部署新版本。"
echo "🔗 線上網址: https://geometry-gradient-generator.vercel.app/"
echo ""
read -p "❓ 是否要開啟 Vercel 儀表板檢查部署狀態? (y/n) " confirm_vercel

if [[ "$confirm_vercel" == "y" || "$confirm_vercel" == "Y" ]]; then
    # 嘗試開啟瀏覽器 (支援 macOS)
    open "https://vercel.com/dashboard"
else
    echo "   👌 完成。請稍等約 1 分鐘後重新整理您的網站。"
fi
