# Codex Pets · 小鲸 & 太宰治

[〔→ 简体中文〕](#简体中文)

Choose Xiaojing, a little whale, or Dazai from *Bungo Stray Dogs* to keep you company in Codex or ChatGPT Work. Watch the GIFs below, then download the **PNG** under your favorite pet for import.

These AI-assisted pets require a client that supports extended custom pet sheets. Each transparent PNG is 1536 × 2288 pixels.

| Xiaojing · 小鲸 | Dazai · 太宰治 |
| --- | --- |
| ![Whale animation](whale/all-states.gif) | ![Dazai animation](dazai/all-states.gif) |
| [〔↓ Whale sprite sheet〕](whale/spritesheet.png) | [〔↓ Dazai sprite sheet〕](dazai/spritesheet.png) |

## Install on Windows

Run **Language.cmd** and choose **1 English**, **2 简体中文** or **3 繁體中文** (Traditional Chinese). Your choice is saved for this Windows user. It applies to installation, import, validation and errors. It leaves existing pets and the Codex interface unchanged. For one run, use `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install.ps1 -Check -Language en`. You can also specify `zh-CN` or `zh-TW`.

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

点击上表中的 [〔↓ 小鲸精灵图〕](whale/spritesheet.png) 或 [〔↓ 太宰治精灵图〕](dazai/spritesheet.png)，选择 **Download raw file**。保留透明背景、尺寸和帧顺序。在支持该格式的客户端使用自定义宠物导入功能，或将 PNG 发给支持宠物管理的 AI，要求先验证格式，再创建新宠物。覆盖旧宠物前请确认。不同客户端版本支持的格式可能不同。无需向本仓库提供账号或登录文件。

小鲸是鲸鱼形象的桌面伙伴。太宰治为《文豪野犬》角色的非官方同人创作，角色及原作权利归原权利人所有。本项目与原作官方和 OpenAI 无关，不授予该角色的商业使用权。
