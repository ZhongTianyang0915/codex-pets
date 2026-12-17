param([string]$File,[string]$Id,[string]$Name,[switch]$Pick,[switch]$Check,[switch]$Quiet)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$homePath=if($env:CODEX_HOME){$env:CODEX_HOME}else{Join-Path $HOME '.codex'}
if(![IO.Path]::IsPathRooted($homePath)){throw 'CODEX_HOME must be absolute.'}
$dest=Join-Path $homePath 'pets'
function Add-Companion([string]$path,[string]$key,[string]$label){
    if($key -cnotmatch '^[a-z0-9][a-z0-9_-]{0,47}$' -or $key -match '^(con|prn|aux|nul|com[0-9]|lpt[0-9])$'){throw 'Use a short ID with lowercase a-z, 0-9, dash or underscore.'}
    if([string]::IsNullOrWhiteSpace($label) -or $label.Length -gt 60 -or $label -match '[\x00-\x1f]'){throw 'Check the display name.'}
    $path=(Get-Item -LiteralPath $path).FullName
    if((Get-Item -LiteralPath $path).Length -gt 20MB){throw 'PNG exceeds 20 MiB.'}
    $data=[IO.File]::ReadAllBytes($path)
    if($data.Length -lt 32 -or [BitConverter]::ToString($data,0,8) -ne '89-50-4E-47-0D-0A-1A-0A' -or [BitConverter]::ToString($data,16,8) -notin '00-00-06-00-00-00-07-50','00-00-06-00-00-00-08-F0'){throw 'Expected a 1536 x 1872 or 1536 x 2288 transparent PNG.'}
    $stream=[IO.MemoryStream]::new($data)
    try{
        $bitmap=[Drawing.Bitmap]::new($stream)
        try{
            if(![Drawing.Image]::IsAlphaPixelFormat($bitmap.PixelFormat)){throw 'Expected a transparent PNG.'}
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
                    if($x -lt $counts[$y] -and !$ink){throw "Missing frame at $x,$y"}
                    if($x -ge $counts[$y] -and $ink -and !($rows -eq 11 -and $x -eq 6 -and $y -eq 0)){throw "Unused cell at $x,$y is occupied"}
                }
            }
        }finally{$bitmap.Dispose()}
    }finally{$stream.Dispose()}
    if($Check){"OK  $key  8 x $rows";return}
    $folder=Join-Path $dest $key
    if(Test-Path -LiteralPath $folder){"Kept existing / 保留已有角色  $key";return}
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
    "Installed / 已安装  $key"
}
if($Pick){
    Add-Type -AssemblyName System.Windows.Forms
    $picker=New-Object Windows.Forms.OpenFileDialog
    $picker.Filter='Transparent PNG|*.png'
    try{if($picker.ShowDialog() -ne 'OK'){return};$File=$picker.FileName}finally{$picker.Dispose()}
    $Id=Read-Host 'ID (a-z, 0-9, dash or underscore)'
    $Name=Read-Host 'Display name / 名称'
    if(!$Id){return}
}
if($File){
    if(!$Name){$Name=$Id}
    Add-Companion $File $Id $Name
}elseif($Id -or $Name){throw 'Choose a PNG with -File.'}
else{
    Add-Companion "$PSScriptRoot\whale\spritesheet.png" 'xiaojing' 'Xiaojing · 小鲸'
    Add-Companion "$PSScriptRoot\dazai\spritesheet.png" 'dazai' 'Dazai · 太宰治'
}
if(!$Quiet -and !$Check){Write-Host 'Restart your local Codex client and select a pet. 重新打开支持本地桌宠的客户端，再选择角色。'}
