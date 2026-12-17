AnimeRestoreX 2.2
=================

動漫插畫 AI 降噪與 1×（只降噪）/ 2× / 4× 放大工具
（waifu2x swin_unet_v3 / swin_unet 模型；ONNX Runtime + DirectML，
由 Microsoft Windows ML Runtime 提供）。
AI denoising and 1x (denoise only) / 2x / 4x upscaling for anime illustrations
(waifu2x swin_unet_v3 / swin_unet models on ONNX Runtime + DirectML from the
Microsoft Windows ML Runtime).


系統需求 / Requirements
-----------------------
- Windows 11 x64（實測：25H2 build 26200）。Windows 10 未測試。
- DirectX 12 顯示卡與最新驅動程式；已實測的只有 NVIDIA GeForce GTX 1060 6GB。
  沒有合適 GPU 時可在「設定」選擇 CPU（在測試電腦上約慢 3 到 10 倍，視倍率而定）。
- 建議 8 GB 記憶體（4× 有透明時程式約用 2.1 GB）。開啟 TTA 時建議 16 GB：
  最大尺寸的 4× 透明圖約用 4.4 GB。
- 不需要安裝；不需要另外安裝 Visual C++ 執行階段；不需要網路連線。
- 未測試：AMD / Intel GPU、6 GB 以下的 GPU、多 GPU（固定使用 Windows 預設的
  顯示卡）、Windows 10、ARM64、遠端桌面與虛擬機器。
- 程式未經數位簽章；第一次執行時 Windows SmartScreen 可能會顯示警告。


AI 模型 / AI models
-------------------
本程式使用 nagadomi/nunif 的 waifu2x 模型（MIT 授權）：1×、2× 是 swin_unet_v3/art，
4× 是 swin_unet/art，共 14 個 .onnx 檔，放在 models\ 底下。
**未附模型的版本**（models 資料夾裡只有 manifest.json）無法處理圖片，
處理時會顯示「缺少 AI 模型檔」。取得含模型的版本後，把它的 models 資料夾
整個複製到 AnimeRestoreX.exe 旁邊即可；程式會用 models\manifest.json 中的
SHA256 檢查每個模型檔，不符就拒絕使用。

The models are MIT licensed. A package without models (only models\manifest.json)
cannot process images and says that the AI model files are missing. Copy the
complete "models" folder of a package that includes them next to AnimeRestoreX.exe;
every file is checked against the SHA256 in models\manifest.json.


使用方式
--------
1. 將整個資料夾解壓縮到任意位置後，執行 AnimeRestoreX.exe。
   第一次啟動時會顯示 Microsoft Windows ML Runtime 的授權條款（英文原文），
   同意後才會繼續；不同意、按 Esc 或關閉視窗時程式會結束。條款改變時會再詢問一次。
   On the first start, AnimeRestoreX shows the Microsoft Windows ML Runtime license
   terms; it continues only if you accept them, otherwise (also Esc or closing the
   window) it closes.
2. 「匯入圖片…」或「匯入資料夾…」加入 PNG / JPEG / WebP 圖片，
   也可以直接把圖片或資料夾從檔案總管拖曳到清單
   （資料夾只匯入該層，不含子資料夾）。
3. 「處理」選擇放大倍率（不放大 1× / 2× / 4×）與降噪強度；
   「輸出」選擇資料夾、格式與品質（WebP 可選有損 / 無損），按「開始處理」。
   「不放大（1×）」只做降噪，必須選擇降噪強度。
4. 完成後會依「失敗 / 未處理 / 成功」列出每個項目，可直接開啟輸出資料夾。

- 「工具 → 設定」：Tile 大小（自動 / 160 / 256 / 352 / 448）、處理裝置（GPU / CPU）、
  TTA、輸出灰階、保留 EXIF、底片顆粒、介面語言（繁體中文 / 日本語 / English）。
- 快捷鍵：Ctrl+O 匯入圖片、Ctrl+Shift+O 匯入資料夾、Ctrl+Enter 開始處理、
  Delete 移除選取項目、Ctrl+, 設定。
- 不會修改或覆寫原始圖片；同名輸出會自動加上 (1)、(2)…。
- 輸入上限 4.5 MP（例如 3000 x 1500），輸出上限 75 MP；WebP 單邊上限 16383 px。
- 不支援 16 位元、HDR、動畫圖片。


2.2.1 變更 / Changes in 2.2.1
-----------------------------
- Qt 由 6.12.0 更新為 6.12.1（修補版，包含內附函式庫的安全性修正），其他不變。
- Qt updated from 6.12.0 to 6.12.1 (patch release, with security fixes in its bundled
  libraries); nothing else changes.


2.2 變更 / Changes in 2.2
-------------------------
- 執行環境改為 Microsoft Windows ML Runtime 2.5.96（內含 ONNX Runtime 1.28.3、
  DirectML 1.15.4），處理結果與 2.1 相同。第一次啟動時需要同意 Microsoft 的授權條款。
- 安全性修正：開啟刻意做壞的圖片時，不會再因為檔案裡宣稱的超大中繼資料而用掉大量
  記憶體（內嵌的色彩描述檔最多讀 32 MB，超過就略過，圖片照常處理）。
- 安全性修正：開啟「保留 EXIF」時，如果原圖的縮圖無法確實移除，就不寫入 EXIF，
  避免把原圖的縮圖帶進輸出檔。
- 新增第三方元件 zlib 1.4（只用來解壓 PNG 內嵌的色彩描述檔）。

- The AI runtime is the Microsoft Windows ML Runtime 2.5.96 (ONNX Runtime 1.28.3,
  DirectML 1.15.4); results are the same as with 2.1. The first start asks you to accept
  the Microsoft license terms.
- Security fixes: a deliberately damaged image can no longer make the program use a lot
  of memory through oversized metadata (embedded colour profiles are read up to 32 MB);
  with "Keep EXIF", the EXIF is left out when the original's thumbnail cannot be removed
  for certain.
- New third-party component: zlib 1.4 (only for embedded PNG colour profiles).


2.1 新功能 / New in 2.1
-----------------------
設定項目預設都是關閉；灰階原圖、ICC、方向是自動處理。
- TTA（測試時增強）：每張圖翻轉、旋轉後處理 8 次再平均，
  處理時間約為 8 倍。大圖 4× 建議 16 GB 記憶體。
- 輸出灰階：原圖是灰階時一律輸出灰階（自動）；勾選後所有輸出都轉成灰階。
- 保留 ICC：原圖內嵌的色彩描述檔原樣寫回輸出，像素不做色彩轉換（自動）。
- 保留 EXIF：複製相機、日期等 EXIF 資料。EXIF 可能包含拍攝位置等個人資訊，
  分享輸出前請留意。方向一律寫成「正常」，因為輸出已經轉正。
- 底片顆粒：AI 處理後加入類似底片的雜訊，強度 0.05–1.00（預設 0.20）；
  同一張圖、同樣設定，加入的顆粒每次都相同。
- PNG／WebP 依 EXIF 方向轉正（自動）：和 JPEG 一樣，預覽、清單縮圖與輸出方向一致。

Options are off by default. TTA (8 runs averaged, about 8 times slower; 16 GB RAM
recommended for large 4x images), grayscale output, keep EXIF (may contain personal
information such as the location), film grain (0.05-1.00, default 0.20, same result every
time). Always on: grayscale sources stay grayscale, the ICC profile is kept without
converting the pixels, PNG / WebP are turned upright from their EXIF orientation.


已知限制 / Known limitations
----------------------------
- 編碼中取消要等目前檔案編碼完成（4× WebP 無損最多約 6 秒），不會留下輸出檔。
- Tile 大小會讓結果略有不同（模型本身的特性）。「自動」用 256，GPU 記憶體
  不足時改用 160，這些項目會在清單與完成摘要中標示。
- 每批第一張會慢幾秒（載入並檢查模型）。
- 用過 GPU 之後約有 280 MB 記憶體保留到程式關閉（不會隨張數增加）。
- 第一次啟動需要同意 Microsoft Windows ML Runtime 的授權條款。

- Cancelling during encoding waits until the current file is encoded (up to about
  6 s for 4x WebP lossless); no output file is left behind.
- The tile size changes the result slightly. Auto uses 256 and 160 when GPU memory
  is short; such items are marked in the list and the summary.
- The first image of a batch takes a few seconds longer.


Usage (English)
---------------
Extract the whole folder anywhere and run AnimeRestoreX.exe. Add images or a
folder (or drag them onto the list), choose upscale (1x = denoise only, 2x, 4x)
and denoise level, the output folder, format and quality, then press Start
(Ctrl+Enter). Tools > Settings: tile size, processing device (GPU / CPU),
TTA, grayscale output, keep EXIF, film grain, language. Source images are never modified; existing output files are never
overwritten.


移除 / Uninstall
----------------
刪除整個資料夾即可。設定存於 HKEY_CURRENT_USER\Software\Kaido-MSVC\AnimeRestoreX
（語言、資料夾、視窗大小與 AnimeRestoreX 1.x 共用；2.x 專屬的設定在其中的 v2
機碼）。如果不再使用任何版本，可刪除整個機碼。

Delete the folder. Settings are kept in HKEY_CURRENT_USER\Software\Kaido-MSVC\
AnimeRestoreX (shared with AnimeRestoreX 1.x; the 2.x-only settings are under "v2").


授權 / License
--------------
- 所有授權與第三方聲明可在「說明 → 關於 AnimeRestoreX → 授權與聲明」查看；
  第一次啟動時同意的 Microsoft 條款可在「授權條款」再次查看
  （licenses\WindowsML\license.txt）。
  轉送給他人時，請保持整個資料夾完整、不做修改（含 LICENSE、
  THIRD_PARTY_NOTICES.md 與 licenses 資料夾）；不得單獨散布 onnxruntime.dll、
  DirectML.dll 或 Microsoft.Windows.AI.MachineLearning.dll。
- AnimeRestoreX: MIT License, Copyright (c) 2026 Kaido-MSVC（LICENSE）
- 第三方元件（Qt 6.12.1 LGPLv3、Microsoft Windows ML Runtime（ONNX Runtime、
  DirectML）、zlib 1.4（zlib License）、Visual C++ 執行階段、模型等）各自適用原授權，
  詳見 THIRD_PARTY_NOTICES.md 與 licenses\ 資料夾。
- Qt 6.12.1 對應原始碼（qtbase / qtimageformats / qttranslations，未修改）
  與本 zip 一同發布於同一位置；檔名與 SHA256 見 THIRD_PARTY_NOTICES.md §2。
- 各檔案的 SHA256 見 MANIFEST.txt。
