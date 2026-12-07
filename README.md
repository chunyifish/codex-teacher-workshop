# 從對話到行動：Codex AI Agent 教師實作工作坊

- **主辦單位**：國立臺北大學 師資培育中心
- **主講人**：李俊儀 教授（國立臺北大學 師資培育中心）
- **活動時間**：2027 年 1 月 27 日（星期三）09:00 – 16:10
- **活動地點**：臺北大學人文學院語言中心 506 資訊教室

![官方宣傳海報](./workshop_poster_16x9.jpg)

## 專案內容

本儲存庫打包了本次工作坊的離線互動說明網站、官方宣傳海報與 **19 張教室大字簡報級 SOIL 教學圖卡**，並可直接開啟 GitHub Pages 作為學員線上操作入口：

- `index.html`：工作坊主網站（含官方海報、19 張圖卡橫向縮圖瀏覽條、全螢幕簡報投影模式＋講師小抄、以及「🧰 學員實作操作手冊 & Prompt 指令包」）
- `workshop_poster_16x9.jpg`：16:9 課程宣傳海報
- `soil-cards.html`：19 張大字簡報級 SOIL 教學圖卡原始檔（支援 `?card=1`～`?card=19` 單張算圖與列印存 PDF）
- `png/`：`01`～`19` 共 19 張 `2400×1350` 高解析度 16:9 PNG 圖卡
- `serve.ps1`：Windows 本機一鍵預覽伺服器腳本（啟動於 `http://localhost:8765/`）

## 五大實戰微實作（先 5 分鐘極速原型，再疊加自選功能）

1. **螢幕錄影原型**（`screen-recorder`）：先能錄螢幕並下載影片 → 後續疊加圓形老師鏡頭（PiP）、音量條與倒數
2. **即時語音雙行字幕**（`MicInterpreter`）：真人開口收音即時出字幕 → 疊加課堂詞彙表與一鍵自動冒煙測試
3. **師生雙向推圖畫畫回傳**（`SOIL-Class`）：老師選圖推送 → 學生在圖上畫畫交卷 → 即時回傳老師大銀幕作品牆
4. **InterAct 真實安裝改造**（`InterAct`）：將原版佔滿螢幕的主控台改造成不佔空間的精巧瀏覽列
5. **2 人線上開會原型**（`codex-online-classroom-guide`）：純 WebRTC 2 人視訊通話 → 疊加螢幕分享、聊天室與鄰座跨機交接

## 本機預覽方式

直接雙擊 `index.html` 即可於瀏覽器離線開啟；或於 Windows PowerShell 執行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\serve.ps1
```

啟動後開啟 `http://localhost:8765/` 即可瀏覽與投影。
