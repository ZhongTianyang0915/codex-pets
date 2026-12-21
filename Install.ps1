param([string]$File,[string]$Id,[string]$Name,[switch]$Pick,[switch]$Check,[switch]$Quiet,
      [ValidateSet('en','zh-CN','zh-TW')][string]$Language,[switch]$SelectLanguage)
$ErrorActionPreference='Stop'
# Some Windows PowerShell hosts report the shell language rather than the display language.
function Get-UserInterfaceLanguage {
    try {
        if(!('LocaleProbe.WindowsUI' -as [type])){
            Add-Type -Namespace LocaleProbe -Name WindowsUI -MemberDefinition '[System.Runtime.InteropServices.DllImport("kernel32.dll")] public static extern ushort GetUserDefaultUILanguage();'
        }
        [Globalization.CultureInfo]::GetCultureInfo([LocaleProbe.WindowsUI]::GetUserDefaultUILanguage()).Name
    } catch { [Globalization.CultureInfo]::CurrentUICulture.Name }
}
$languages=@('en','zh-CN','zh-TW')
$preference=Join-Path $env:LOCALAPPDATA 'CodexPets\language.txt'
if($SelectLanguage -and !$Language){
    $answer=Read-Host '1 English   2 简体中文   3 繁體中文'
    if($answer -notmatch '^[123]$'){return}
    $Language=$languages[[int]$answer-1]
}
if(!$Language -and [IO.File]::Exists($preference)){
    try{
        $saved=[IO.File]::ReadAllText($preference).Trim()
        if($saved -cin $languages){$Language=$saved}
    }catch [IO.IOException]{}catch [UnauthorizedAccessException]{}
}
if(!$Language){
    $culture=Get-UserInterfaceLanguage
    $Language=if($culture -match '^zh-(TW|HK|MO|Hant|CHT)'){'zh-TW'}elseif($culture -match '^zh'){'zh-CN'}else{'en'}
}
function TextFor([string]$en,[string]$cn,[string]$tw){
    if($Language -eq 'zh-CN'){return $cn}
    if($Language -eq 'zh-TW'){return $tw}
    return $en
}
if($SelectLanguage){
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($preference))
    $tempFile=$preference+'.'+[guid]::NewGuid().ToString('N')+'.tmp'
    try{
        [IO.File]::WriteAllText($tempFile,(TextFor 'en' 'zh-CN' 'zh-TW'),[Text.Encoding]::ASCII)
        if([IO.File]::Exists($preference)){[IO.File]::Replace($tempFile,$preference,($tempFile+'.old'))}
        else{[IO.File]::Move($tempFile,$preference)}
    }finally{[IO.File]::Delete($tempFile);[IO.File]::Delete($tempFile+'.old')}
    TextFor 'Language saved.' '语言设置已保存。' '已儲存語言設定。'
    return
}
Add-Type -AssemblyName System.Drawing
$homePath=if($env:CODEX_HOME){$env:CODEX_HOME}else{Join-Path $HOME '.codex'}
if(![IO.Path]::IsPathRooted($homePath)){throw (TextFor 'CODEX_HOME must be absolute.' 'CODEX_HOME 必须为绝对路径。' 'CODEX_HOME 必須是絕對路徑。')}
$dest=Join-Path $homePath 'pets'
function Add-Companion([string]$path,[string]$key,[string]$label){
    if($key -cnotmatch '^[a-z0-9][a-z0-9_-]{0,47}$' -or $key -match '^(con|prn|aux|nul|com[0-9]|lpt[0-9])$'){throw (TextFor 'Use a short ID with lowercase a-z, 0-9, dash or underscore.' '角色标识须以小写字母或数字开头，可含短横线和下划线，最多 48 个字符。请避开系统保留名称。' '角色識別碼須以小寫英文字母或數字開頭，可含連字號和底線，最多 48 個字元。請避開系統保留名稱。')}
    if([string]::IsNullOrWhiteSpace($label) -or $label.Length -gt 60 -or $label -match '[\x00-\x1f]'){throw (TextFor 'Check the display name.' '请检查显示名称。' '請檢查顯示名稱。')}
    if(!(Test-Path -LiteralPath $path -PathType Leaf)){throw (TextFor 'PNG file not found.' '找不到 PNG 文件。' '找不到 PNG 檔案。')}
    $path=(Get-Item -LiteralPath $path).FullName
    if((Get-Item -LiteralPath $path).Length -gt 20MB){throw (TextFor 'PNG exceeds 20 MiB.' 'PNG 文件超过 20 MiB。' 'PNG 檔案超過 20 MiB。')}
    $data=[IO.File]::ReadAllBytes($path)
    if($data.Length -lt 32 -or [BitConverter]::ToString($data,0,8) -ne '89-50-4E-47-0D-0A-1A-0A' -or [BitConverter]::ToString($data,16,8) -notin '00-00-06-00-00-00-07-50','00-00-06-00-00-00-08-F0'){throw (TextFor 'Expected a 1536 x 1872 or 1536 x 2288 transparent PNG.' '请选择 1536 × 1872 或 1536 × 2288 的透明 PNG。' '請選擇 1536 × 1872 或 1536 × 2288 的透明 PNG。')}
    $stream=[IO.MemoryStream]::new($data)
    try{
        $bitmap=[Drawing.Bitmap]::new($stream)
        try{
            if(![Drawing.Image]::IsAlphaPixelFormat($bitmap.PixelFormat)){throw (TextFor 'Expected a transparent PNG.' '请使用透明 PNG。' '請使用透明 PNG。')}
            $rows=[int]($bitmap.Height/208)
            $counts=@(6,8,8,4,5,8,6,6,6,8,8)
            for($y=0;$y -lt $rows;$y++){
                for($x=0;$x -lt 8;$x++){
                    $ink=0
                    for($j=3;$j -lt 208;$j+=8){
                        for($i=3;$i -lt 192;$i+=8){
                            if($bitmap.GetPixel(192*$x+$i,208*$y+$j).A -gt 32){$ink++}
                        }
                    }
                    if($x -lt $counts[$y] -and !$ink){throw (TextFor "Missing frame at $x,$y" "坐标 ($x,$y) 缺少动画帧。" "座標 ($x,$y) 缺少影格。")}
                    if($x -ge $counts[$y] -and $ink -and !($rows -eq 11 -and $x -eq 6 -and $y -eq 0)){throw (TextFor "Unused cell at $x,$y is occupied" "坐标 ($x,$y) 应留空。" "座標 ($x,$y) 應留空。")}
                }
            }
        }finally{$bitmap.Dispose()}
    }finally{$stream.Dispose()}
    if($Check){"$(TextFor 'Verified' '验证通过' '驗證通過')  $key  8 x $rows";return}
    $folder=Join-Path $dest $key
    if(Test-Path -LiteralPath $folder){"$(TextFor 'Kept existing' '保留已有角色' '保留現有角色')  $key";return}
    New-Item -ItemType Directory -Path $dest -Force|Out-Null
    $stage=Join-Path $dest ('.pending-'+[guid]::NewGuid())
    [void][IO.Directory]::CreateDirectory($stage)
    try{
        $sheet=Join-Path $stage 'spritesheet.png'
        [IO.File]::WriteAllBytes($sheet,$data)
        $manifest=[ordered]@{id=$key;displayName=$label;description=$label;spritesheetPath='spritesheet.png';frame=[ordered]@{width=192;height=208;columns=8;rows=$rows}}
        [IO.File]::WriteAllText((Join-Path $stage 'pet.json'),($manifest|ConvertTo-Json -Depth 4),[Text.UTF8Encoding]::new($false))
        [IO.Directory]::Move($stage,$folder)
    }finally{
        if(Test-Path -LiteralPath $stage){
            foreach($f in 'pet.json','spritesheet.png'){
                $temp=Join-Path $stage $f
                if(Test-Path -LiteralPath $temp){Remove-Item -LiteralPath $temp}
            }
            [IO.Directory]::Delete($stage)
        }
    }
    "$(TextFor 'Installed' '已安装' '已安裝')  $key"
}
if($Pick){
    Add-Type -AssemblyName System.Windows.Forms
    $picker=New-Object Windows.Forms.OpenFileDialog
    $picker.Filter=TextFor 'Transparent PNG|*.png' '透明 PNG 图片|*.png' '透明 PNG 圖片|*.png'
    $picker.Title=TextFor 'Import a pet' '导入桌宠' '匯入桌面寵物'
    try{if($picker.ShowDialog() -ne 'OK'){return};$File=$picker.FileName}finally{$picker.Dispose()}
    $Id=Read-Host (TextFor 'ID (a-z, 0-9, dash or underscore)' '角色标识（小写字母、数字、短横线或下划线）' '角色識別碼（小寫英文字母、數字、連字號或底線）')
    $Name=Read-Host (TextFor 'Display name' '显示名称' '顯示名稱')
    if(!$Id){return}
}
if($File){
    if(!$Name){$Name=$Id}
    Add-Companion $File $Id $Name
}elseif($Id -or $Name){throw (TextFor 'Choose a PNG with -File.' '请用 -File 指定 PNG 文件。' '請用 -File 指定 PNG 檔案。')}
else{
    Add-Companion "$PSScriptRoot\whale\spritesheet.png" 'xiaojing' 'Xiaojing · 小鲸'
    Add-Companion "$PSScriptRoot\dazai\spritesheet.png" 'dazai' 'Dazai · 太宰治'
}
if(!$Quiet -and !$Check){Write-Host (TextFor 'Restart a compatible client and select a pet.' '重新打开支持本地桌宠的客户端，再选择角色。' '請重新開啟支援本機桌面寵物的用戶端，再選取角色。')}
