# 幾何漸層生成器 (Geometric Gradient Generator)

這是一個靜態網頁專案，使用 p5.js 製作的互動式幾何圖形生成器。

## 如何部署到 Vercel (How to Deploy)

本專案已準備好部署所需的檔案。您可以透過以下方式部署：

### 方法一：使用 Vercel CLI (推薦)

1. 安裝 Vercel CLI (如果尚未安裝):
   \`npm i -g vercel\`

2. 在終端機進入此資料夾:
   \`cd vercel-deploy\`

3. 執行部署指令:
   \`vercel\`

4. 跟隨畫面提示完成設定即可。

### 方法二：透過 GitHub 整合

1. 將 `vercel-deploy` 資料夾中的內容推送到 GitHub 儲存庫。
2. 在 [Vercel Dashboard](https://vercel.com/dashboard) 點擊 "Add New Project"。
3. 匯入您的儲存庫，Vercel 會自動偵測並部署。

## 檔案結構

- `index.html`: 主程式檔案 (包含 HTML/CSS/JS)
- `vercel.json`: Vercel 的部署設定檔

