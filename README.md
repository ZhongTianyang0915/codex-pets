# Codex Pets · 小鲸 & 太宰治

[〔→ 简体中文〕](#简体中文) · [〔→ 繁體中文〕](#繁體中文)

Choose Xiaojing, a little whale, or Dazai from *Bungo Stray Dogs* to keep you company in Codex or ChatGPT Work. Watch the GIFs below, then download the **PNG** under your favorite pet for import.

These AI-assisted pets require a client that supports extended custom pet sheets. Each transparent PNG is 1536 × 2288 pixels.

| Xiaojing · 小鲸 | Dazai · 太宰治 |
| --- | --- |
| ![Whale animation](whale/all-states.gif) | ![Dazai animation](dazai/all-states.gif) |
| **[Whale sprite sheet](whale/spritesheet.png)** | **[Dazai sprite sheet](dazai/spritesheet.png)** |

## Install on Windows

Run **Language.cmd** and choose **1 English**, **2 简体中文** or **3 繁體中文**. Your choice is saved for this Windows user. It applies to installation, import, validation and errors. It leaves existing pets and the Codex interface unchanged. For one run, use `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install.ps1 -Check -Language en`. You can also specify `zh-CN` or `zh-TW`.

1. [**Download the latest ZIP**](https://github.com/ZhongTianyang0915/codex-pets/releases/latest) and extract it. Double-click **Install.cmd** to add the two bundled pets to the local Codex pets folder.
2. To add a custom character, open **Import.cmd**, choose a transparent PNG and enter a new ID and name. Use a 1536 × 1872 or 1536 × 2288 sheet. The installer checks the layout and samples occupied cells. It does not judge animation quality.
3. Restart a client that supports local pets and select the pet yourself. Existing folders and your current selection are preserved. To uninstall, remove only the corresponding folder under `$CODEX_HOME/pets` (default `%USERPROFILE%\.codex\pets`). Folder names are `xiaojing`, `dazai` or your chosen ID.

This local installer does not sync to ChatGPT accounts. Clients that only support account imports should use the original PNGs as described below.

## Use

Open a sprite sheet and choose **Download raw file**. Keep its transparency, dimensions and frame order intact. If your client supports extended custom pets, use its pet creation or import feature. For a compatible pet assistant, attach the PNG and ask it to validate and import the sheet as a new pet. Confirm before replacing an existing pet. Features and supported sheet formats vary by app version. No account IDs or login files are required from this repository.

Xiaojing is a whale companion. Dazai is unofficial fan art inspired by Osamu Dazai from *Bungo Stray Dogs*. The character and original work belong to their respective rights holders. This project is unaffiliated with the franchise and OpenAI. No commercial rights to the character are granted.

---

## 简体中文

想让小鲸或《文豪野犬》里的太宰治陪你写代码？先看上表的 GIF 动画，再下载喜欢的角色下方的 **PNG 精灵图** 用于导入。

两只宠物均由 AI 辅助制作，每张透明 PNG 为 1536 × 2288 像素。需要支持扩展自定义宠物格式的 Codex 或 ChatGPT Work 客户端。

### 在 Windows 安装

双击 **Language.cmd**，输入 **1 英文**、**2 简体中文** 或 **3 繁體中文** 对应的数字。安装、导入、校验及错误提示将使用所选语言，选择按 Windows 用户保存。已安装的桌宠和 Codex 的语言不变。单次运行也可用 `-Language zh-CN` 指定语言。

1. [**下载最新 ZIP**](https://github.com/ZhongTianyang0915/codex-pets/releases/latest) 并解压，双击 **Install.cmd** 安装两只现有桌宠。
2. 要扩充角色，打开 **Import.cmd**，选择透明 PNG 并填写新 ID 和名称。支持 1536 × 1872 或 1536 × 2288。安装器检查尺寸并抽样检查帧占用情况，动画质量需要自行预览。
3. 重启支持本地桌宠的客户端，手动选择角色。不会覆盖同名目录，也不会更改当前选择。卸载时仅删除 `$CODEX_HOME/pets`（默认 `%USERPROFILE%\.codex\pets`）中对应的 `xiaojing`、`dazai` 或自定义 ID 文件夹。

本地安装不会同步到 ChatGPT 账号。仅支持账号导入的客户端可使用下方方法。

### 使用方法

点击上表中的 **[小鲸精灵图](whale/spritesheet.png)** 或 **[太宰治精灵图](dazai/spritesheet.png)**，选择 **Download raw file**。保留透明背景、尺寸和帧顺序。在支持该格式的客户端使用自定义宠物导入功能，或将 PNG 发给支持宠物管理的 AI，要求先验证格式，再创建新宠物。覆盖旧宠物前请确认。不同客户端版本支持的格式可能不同。无需向本仓库提供账号或登录文件。

小鲸是鲸鱼形象的桌面伙伴。太宰治为《文豪野犬》角色的非官方同人创作，角色及原作权利归原权利人所有。本项目与原作官方和 OpenAI 无关，不授予该角色的商业使用权。

---

## 繁體中文

選擇小鯨或《文豪野犬》的太宰治，讓桌面寵物陪你寫程式。可先觀看上方的 GIF 動畫，再下載喜歡的角色下方的 PNG 圖集。

兩個角色均由 AI 輔助製作。每張透明 PNG 圖集為 1536 × 2288 像素。請使用支援擴充自訂寵物格式的 Codex 或 ChatGPT Work 用戶端。

### 在 Windows 安裝

1. [〔↓ 下載最新 ZIP 檔〕](https://github.com/ZhongTianyang0915/codex-pets/releases/latest) 並解壓縮。按兩下 **Language.cmd**，選擇 **1 英文**、**2 简体中文** 或 **3 繁體中文**。安裝、匯入、驗證及錯誤提示會沿用此設定。語言偏好會依 Windows 使用者儲存，不會變更 Codex 本身的語言。單次執行也能用 `-Language zh-TW` 指定語言。
2. 按兩下 **Install.cmd** 安裝兩個內建角色。如要新增自訂角色，請開啟 **Import.cmd**，選擇透明 PNG 並輸入新識別碼及名稱。支援 1536 × 1872 或 1536 × 2288 像素的圖集。安裝程式會檢查尺寸及抽樣驗證各格是否有影像。動畫品質請自行預覽。
3. 重新開啟支援本機桌面寵物的用戶端，手動選取角色。現有同名資料夾和目前選取的角色會保留。解除安裝時，僅刪除 `$CODEX_HOME/pets`（預設為 `%USERPROFILE%\.codex\pets`）下對應的 `xiaojing`、`dazai` 或自訂角色資料夾。

本機安裝不會同步到 ChatGPT 帳戶。若用戶端只支援帳戶匯入，請依下方步驟使用原始 PNG。

### 使用方式

開啟[〔↓ 小鯨圖集〕](whale/spritesheet.png)或[〔↓ 太宰治圖集〕](dazai/spritesheet.png)，選擇 **Download raw file**。保留透明背景、尺寸和影格順序。使用支援此格式的寵物建立或匯入功能，或將 PNG 交給相容的 AI 助手驗證後匯入。覆蓋現有角色前請先確認。各版本支援的功能及圖集格式可能不同，這個儲存庫不需要你的帳戶識別碼或登入檔。

小鯨是鯨魚造型的桌面夥伴。太宰治為《文豪野犬》角色的非官方同人創作，角色及原作的權利均屬各權利人。本專案與原作官方及 OpenAI 無隸屬關係，亦不授予任何角色商用權利。
