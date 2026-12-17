<!-- Release 說明（v2.2.1）。格式比照 v2.2.0；標題：AnimeRestoreX v2.2.1。 -->

AnimeRestoreX v2.2.1 把 Qt 從 6.12.0 更新為修補版 6.12.1，其他沒有改變。AI 模型、Windows ML Runtime 與所有功能都和 v2.2.0 相同；同樣的圖片與設定，處理結果也相同。

## 變更

- **Qt 更新為 6.12.1**：Qt 負責使用者介面與圖片讀寫。「關於」視窗現在會顯示完整的 Qt 版本。
- **設定會沿用**：已在 v2.2.0 同意過 Microsoft 授權條款的話，不會再詢問一次。

## 安全性修正

- Qt 6.12.1 內附的函式庫一併更新，包含安全性修正：libpng 1.6.59、zlib 1.4、HarfBuzz 15.1.0，另有 libjpeg-turbo 3.2.1、FreeType 2.15.0、PCRE2 10.49 等。目前沒有發現 v2.2.0 會受這些問題影響的使用方式，這次屬於預防性更新。

## 已知問題

- **Microsoft 尚未回覆 EULA 的詢問**：Windows ML Runtime 散布時要求使用者同意條款的方式，已向 Microsoft 詢問但還沒有回覆；目前採第一次啟動時顯示條款並要求同意。
- TTA 很慢、很耗記憶體；ICC 不做色彩轉換；含透明的灰階輸出存成三個相同的色彩通道；只讀 EXIF 的方向（與 v2.1 相同）。
- 編碼中取消要等目前檔案編碼完成；Tile 大小會讓結果略有不同；每批第一張會慢幾秒。
- 只在 Windows 11 + NVIDIA GeForce GTX 1060 6GB 上實測；AMD／Intel GPU、Windows 10 未測試。
- 如果遇到問題，2.2.0 仍可在 Releases 頁面下載。

## 系統需求

- Windows 11 x64、支援 DirectX 12 的顯示卡（沒有合適的 GPU 時可在設定選擇 CPU）。
- 記憶體：建議 8 GB；開啟 TTA 處理大圖 4× 時建議 16 GB。
- 不需要安裝，模型已包含在內。程式未數位簽章。

## 下載與使用

下載 `AnimeRestoreX-2.2.1-win64-with-models.zip`，完整解壓縮後執行 `AnimeRestoreX.exe`。從 v2.2.0 更新時，解壓到新資料夾即可，設定會沿用；從更早的版本更新或第一次使用時，啟動後需要同意 Microsoft 的授權條款。

## 檔案與授權

- `AnimeRestoreX-2.2.1-win64-with-models.zip`：程式與模型
- `SHA256SUMS-AnimeRestoreX-2.2.1-win64-with-models.txt`：SHA-256 校驗值
- `qtbase`、`qtimageformats`、`qttranslations` 的 `-everywhere-src-6.12.1.zip`：Qt 6.12.1 對應原始碼（LGPL），一般使用者不需要下載

AnimeRestoreX 自有程式碼採 MIT；模型採 MIT；Qt 6.12.1 採 LGPLv3；Microsoft Windows ML Runtime（`onnxruntime.dll`、`DirectML.dll`、`Microsoft.Windows.AI.MachineLearning.dll`）依 Microsoft 軟體授權條款散布；zlib 1.4（只用來解壓 PNG 的色彩描述檔）採 zlib License。包內附 `LICENSE`、`THIRD_PARTY_NOTICES.md` 與 `licenses/`。

`AnimeRestoreX-2.2.1-win64-with-models.zip` SHA256：
```
39aad021dc2d1444b2b40d4a3eaa2502b43779a0008aa4d912358689da156384
```

**完整變更：** https://github.com/Kaido-MSVC/AnimeRestoreX/compare/v2.2.0...v2.2.1
