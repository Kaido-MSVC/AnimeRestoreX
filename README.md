# AnimeRestoreX

## 繁體中文介紹

AnimeRestoreX 是為動畫風格插畫設計的 Windows x64 桌面工具。它使用 waifu2x 模型，可在原尺寸進行 AI 降噪（1×），也可將圖片放大至 2× 或 4×。以 ONNX Runtime 和 DirectML 使用 GPU，也可在設定中選擇 CPU 處理；2.2 起這些元件改由 Microsoft Windows ML Runtime 提供。

- 支援 PNG、JPEG 和 WebP 讀寫，WebP 可選有損或無損輸出。
- 可拖放圖片或整個資料夾進行批次處理。工作清單顯示縮圖，並提供原圖與結果並排預覽、單張和整批進度及預估剩餘時間。
- 介面支援繁體中文、日文與英文，並可隨 Windows 切換淺色或深色外觀。
- 2.1 新增（選項在「工具 → 設定」，預設關閉；灰階原圖、ICC 與方向是自動處理）：
  - **TTA**：每張圖翻轉、旋轉後處理 8 次再平均，處理時間約 8 倍；大圖 4× 建議 16 GB 記憶體。
  - **輸出灰階**：灰階原圖一律輸出灰階，也可讓所有輸出都轉成灰階。
  - **保留 ICC**：原圖內嵌的色彩描述檔原樣寫回輸出，像素不做色彩轉換（固定行為）。
  - **保留 EXIF**：複製相機、日期等資料。EXIF 可能包含拍攝位置等個人資訊，分享前請留意。
  - **底片顆粒**：AI 處理後加入類似底片的雜訊，強度可調；同一張圖、同樣設定，結果每次相同。
  - **PNG／WebP 依 EXIF 轉正**：和 JPEG 一樣依方向資訊轉正，預覽、清單縮圖與輸出一致。
- 2.2 變更：
  - **執行環境改為 Microsoft Windows ML Runtime 2.5.96**（內含 ONNX Runtime 1.28.3、DirectML 1.15.4），處理結果與 2.1 相同。**第一次啟動時會顯示 Microsoft 的授權條款**，同意後才能使用，不同意（或按 Esc、關閉視窗）程式就會結束；之後可在「說明 → 關於 → 授權條款」再看一次。
  - **安全性修正**：開啟刻意做壞的圖片時，不再因為檔案裡宣稱的超大中繼資料而用掉大量記憶體（內嵌的色彩描述檔最多讀 32 MB，超過就略過，圖片照常處理）；開啟「保留 EXIF」時，若原圖的縮圖無法確實移除，就不寫入 EXIF，避免把原圖縮圖帶進輸出檔。
  - 新增第三方元件 zlib 1.4（只用來解壓 PNG 內嵌的色彩描述檔），授權見 `licenses/zlib/LICENSE`。
- 2.2.1 變更：Qt 由 6.12.0 更新為 6.12.1（修補版，包含內附函式庫的安全性修正），其他不變。

各版本與下載請見 [Releases](https://github.com/Kaido-MSVC/AnimeRestoreX/releases)。實測平台與硬體列於下方[系統需求](#system-requirements-v22)，模型與第三方元件的散布注意事項見[發行封裝說明](#release-package)。

## English overview

Windows x64 desktop tool for AI denoising (1x) and 2x/4x upscaling of anime
illustrations, using the waifu2x swin_unet_v3 and swin_unet models (nagadomi/nunif,
ONNX) on ONNX Runtime + DirectML (since 2.2 from the Microsoft Windows ML Runtime) and
Qt 6.12 Widgets.

## Features

- AI denoising without upscaling (1x) and 2x upscaling with waifu2x swin_unet_v3/art,
  4x upscaling with swin_unet/art; PNG, JPEG and WebP input and output (WebP lossy or lossless).
- GPU through DirectML (any DirectX 12 GPU), or the CPU when chosen in the settings.
- Batch list with thumbnails; add images or whole folders, also by drag and drop.
- Side-by-side preview of the original and the result (fit to window or 100%).
- Progress for the current image (reading → AI processing → encoding) and for
  the whole batch, with an estimated time left. The estimate is based on the
  image size and the speed measured on your GPU, and is marked as an estimate.
- 2.1 (options in Tools > Settings, off by default; grayscale sources, ICC and orientation are automatic):
  - TTA (test-time augmentation): every image is flipped / rotated and processed 8 times,
    then averaged; about 8 times the processing time. 16 GB RAM recommended for large 4x images.
  - Grayscale: grayscale images stay grayscale (automatic); optionally every output is grayscale.
  - ICC: an embedded colour profile is written back to the output, the pixels are not
    converted (always on).
  - Keep EXIF: camera, date and other EXIF data are copied. EXIF may contain personal
    information such as the location where a photo was taken.
  - Film grain: film-like noise after the AI processing, adjustable strength; the same image
    with the same settings always gets the same grain.
  - PNG and WebP are turned upright from their EXIF orientation, like JPEG (always on);
    the preview, the list thumbnail and the output agree.
- 2.2:
  - The AI runtime is the Microsoft Windows ML Runtime 2.5.96 (ONNX Runtime 1.28.3,
    DirectML 1.15.4); results are the same as with 2.1. **The first start shows the Microsoft
    license terms**; AnimeRestoreX continues only if you accept them (declining, Esc or
    closing the window ends it). Help > About > License Agreement shows them again.
  - Security fixes: a deliberately damaged image can no longer make the program use a lot of
    memory through oversized metadata (an embedded colour profile is read up to 32 MB,
    larger ones are skipped and the image is processed as usual); with "Keep EXIF", the EXIF
    is left out when the original's thumbnail cannot be removed for certain.
  - New third-party component: zlib 1.4 (only to decompress embedded PNG colour profiles).
- 2.2.1: Qt updated from 6.12.0 to 6.12.1 (patch release, with security fixes in its bundled
  libraries); nothing else changes.
- Light and dark theme that follows the Windows setting.
- User interface in 繁體中文, 日本語 and English; high-DPI aware.

The changes in each version are listed on the [Releases page](https://github.com/Kaido-MSVC/AnimeRestoreX/releases).

## Download

Download the latest version from the
[Releases page](https://github.com/Kaido-MSVC/AnimeRestoreX/releases/latest):
take `AnimeRestoreX-<version>-win64-with-models.zip`, extract the entire archive,
then run `AnimeRestoreX.exe` (no installation; the AI models are included). To check
the download, compare its SHA256 with `SHA256SUMS-<package name>.txt` attached to the
same release. The executable is unsigned.

v1.2 and older stay on the Releases page; they use waifu2x-ncnn-vulkan and need
Windows 10 1809+ or Windows 11 (x64), a Vulkan-capable GPU and a compatible driver.

## System requirements (v2.2)

| | Requirement | Basis |
|---|---|---|
| OS | **Windows 11 x64** (tested: 25H2, build 26200) | the only tested system |
| | Windows 10: **not tested** | Qt 6.12: Windows 10 1809+ / 11 (Qt 6.12 is the last Qt with Windows 10 support); Windows ML package: Windows 10 19H1 (build 18362) or later |
| GPU | DirectX 12 GPU with a current driver. **Tested: NVIDIA GeForce GTX 1060 6GB** only | DirectML 1.15.4 (Windows ML 2.5.96) |
| GPU memory | Auto tile 256: about 1.2 GB at 1x/2x, 0.8 GB at 4x per model (twice that with transparency); tile 448 about 3 GB | measured on the GTX 1060 (P1 redo) |
| RAM | **8 GB recommended**. Peak private memory of the app: about 1.3 GB at 1x, 1.7 GB at 2x, 1.2 GB at 4x, 2.1 GB at 4x with transparency | measured (1x/2x P1 close, 4x P3) |
| RAM with TTA (2.1) | **16 GB recommended**. The largest 4x image with transparency (2634×1708 → 72 MP) peaks at about 4.4 GB (4,185 MiB) with TTA, 3.5 GB (3,359 MiB) without | measured (v2.1 P3) |
| CPU mode | works without a GPU, about 3 to 10 times slower than the GTX 1060 on the test PC, depending on the scale | measured (P2 redo) |

Not tested: AMD and Intel GPUs, GPUs with less than 6 GB, more than one GPU (the
Windows default adapter is always used), Windows 10, ARM64, remote desktop and
virtual machines.

## Known limitations (v2.2)

- **First start needs the Microsoft license terms accepted** (Windows ML Runtime). The
  acceptance is stored in the settings; it is asked again only if the terms change.

- **Cancel during encoding waits for the encoder.** A cancel during AI processing
  stops within about 0.1 s (GPU) or immediately (CPU), but a file that is being
  encoded is finished first and then discarded: up to about 6 s for a 4x WebP
  lossless output. The status bar says "finishing the encoding of the current file".
  No output file is left behind.
- **The tile size changes the result slightly** (a property of the swin_unet
  models, the same upstream). Auto uses 256 and falls back to 160 only when GPU
  memory is short or runs out; such items are marked in the list and in the
  summary. Choose a fixed tile size in the settings for identical results.
- The first image of a batch takes a few seconds longer (the AI models are loaded
  and checked); the time estimate learns this separately.
- After the GPU has been used, about 280 MB of memory stays allocated by the
  DirectML runtime until the program closes (it does not grow with more images).
- v1.2 and v2.x share the language, folder and window settings; the AI settings
  and measured speeds of v2.x are kept separately ("v2/"), so v1.2 keeps its own.
- **ICC profiles are kept, not converted.** A viewer without colour management shows
  the output exactly as it shows the original.
- **EXIF orientation**: only the EXIF Orientation tag is read; an orientation that is
  given only in XMP is ignored.

## Development notes

UI plan: `docs/v1.1-ui-plan.md`; build and decision log: `docs/開發記錄.md`.
Theme: `src/ui/Theme.cpp` (tokens + style sheet). The chevron images in
`resources/theme/` are regenerated with `pwsh -File tools/make-theme-arrows.ps1`.

## Release package

```powershell
pwsh -File tools/package.ps1                  # dist/AnimeRestoreX-<ver>-win64.zip (no models)
pwsh -File tools/package.ps1 -IncludeModels   # dist/AnimeRestoreX-<ver>-win64-with-models.zip (the 14 models)
```

`-Suffix <tag>` adds a test-build tag to the package name and to `MANIFEST.txt`.
If `<name>.zip` or `SHA256SUMS-<name>.txt` already exists in the output folder, the script
stops before building; `-Force` overwrites them. The name comes from the project version,
so use `-Suffix` for trial builds while the version is unchanged (the released zip has the
same name).

The script configures and builds a clean Release in `.package/build` (tests off),
assembles a fresh staging folder from an explicit allowlist (nothing is taken from
`build/` or `dist/`), and refuses to zip if any file is not on the allowlist, an
old-engine file appears, a copy differs from its source, the runtime DLLs
(`onnxruntime.dll`, `DirectML.dll`, `Microsoft.Windows.AI.MachineLearning.dll`) do not
match the version and SHA-256 in `models/manifest.json`, or a
shipped binary imports a DLL that is neither shipped nor part of Windows. The zip is
re-extracted and compared file by file. While `models/manifest.json` says the model
licence is `UNRESOLVED`, a package with models is written to
`tools/winml-probe/_work/p5/` with `-INTERNAL` in its name, never to `dist/`.

Publish together: the zip, the three Qt 6.12.1 source archives copied next to it
(LGPLv3 corresponding source), and `SHA256SUMS-<package name>.txt`.
License texts: `LICENSE` (MIT, Kaido-MSVC), `THIRD_PARTY_NOTICES.md.in`, `licenses/`
(regenerate with `tools/collect-licenses.ps1`). The build writes
`THIRD_PARTY_NOTICES.md` next to the executable and copies `LICENSE` and `licenses/`
there; the package ships them. Help > About > Licenses and Notices shows every licence
and third-party notice. Since v2.2 (Windows ML runtime) the first start asks for consent
to the Microsoft Windows ML Runtime license terms (`licenses/WindowsML/license.txt`,
embedded in the exe) before the runtime DLLs load; Help > About > License Agreement
shows them again.

Icons: `resources/icons/app.svg` is the source; the committed `app.ico` and
`app_<size>.png` are regenerated with `pwsh -File tools/make-icons.ps1`
(developer-only, needs Qt Svg). Normal builds use the committed files.

UI languages: 繁體中文, 日本語, English (source). Translations live in
`translations/*.ts`; refresh them with `cmake --build build/debug --target update_translations`.

## Build

Requirements: Qt 6.12.1 msvc2022_64 at `D:\qt\6.12.1\msvc2022_64`,
Visual Studio 2026 with MSVC 14.52 (C++23), CMake, Ninja (paths in `CMakePresets.json`).

```powershell
pwsh -File build.ps1 -Preset release        # fetches the runtime and models on first run
pwsh -File build.ps1 -Preset debug -Test    # with developer tests (some use the GPU)
```

`tst_ui_layout` runs the window size / layout checks on the real `windows`
platform (windows flash briefly); the other UI tests run offscreen.

The pinned Windows ML package `Microsoft.Windows.AI.MachineLearning` 2.5.96 (ONNX
Runtime 1.28.3, DirectML 1.15.4) is fetched and SHA-256-checked by
`tools/fetch-runtime.ps1` (`build.ps1 -OrtFlavor upstream` builds against the upstream
ONNX Runtime 1.24.4 + DirectML 1.15.4 packages of v2.0 / v2.1 instead; `tools/package.ps1`
packages the flavor named in `models/manifest.json`); the zlib 1.4 source (inflate only,
compiled statically for bounded PNG iCCP decompression) is fetched and SHA-256-checked by
`tools/fetch-zlib.ps1`; the nunif models are fetched, converted and checked against `models/manifest.json` by
`tools/fetch-models.ps1`. Neither is stored in git.

Specification: `設計規劃.md`, `docs/可行性評估.md`; build/decision log: `docs/開發記錄.md`.
