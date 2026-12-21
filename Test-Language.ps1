$ErrorActionPreference='Stop'
$previous=$env:CODEX_HOME
$oldLocal=$env:LOCALAPPDATA
$test=Join-Path ([IO.Path]::GetTempPath()) ('CodexPetTest-'+[guid]::NewGuid().ToString('N'))
$env:CODEX_HOME=$test
$env:LOCALAPPDATA=$test
try{
    foreach($culture in 'en','zh-CN','zh-TW'){
        $status=@(& "$PSScriptRoot\Install.ps1" -Check -Language $culture)
        $expect=@{en='Verified';'zh-CN'='验证通过';'zh-TW'='驗證通過'}[$culture]
        if($status.Count -ne 2 -or $status[0] -notlike "$expect*" -or (Test-Path "$test\pets")){throw "Check failed $culture"}
        $saved= & "$PSScriptRoot\Install.ps1" -Language $culture -SelectLanguage
        if([IO.File]::ReadAllText("$test\CodexPets\language.txt") -cne $culture){throw 'Language not saved'}
        $reject=$false
        try { & "$PSScriptRoot\Install.ps1" -Id 'invalid!' -File "$PSScriptRoot\whale\spritesheet.png" -Name 'demo' -Check }
        catch { $reject=$_.Exception.Message -like (@{en='Use a short ID*';'zh-CN'='角色标识*';'zh-TW'='角色識別碼*'}[$culture]) }
        if(!$reject){throw "Bad ID error $culture"}
        "PASS $culture validation, persistent language, invalid ID"
    }
    $created=@(& "$PSScriptRoot\Install.ps1" -Quiet)
    $kept=@(& "$PSScriptRoot\Install.ps1" -Quiet)
    if($created.Count -ne 2 -or $kept.Count -ne 2 -or $kept[1] -notlike '保留現有角色*'){throw 'Existing pets not preserved'}
    'PASS isolated install and repeat install'
}finally{
    $env:CODEX_HOME=$previous
    $env:LOCALAPPDATA=$oldLocal
    if([IO.Path]::GetDirectoryName($test) -eq [IO.Path]::GetTempPath().TrimEnd('\') -and [IO.Path]::GetFileName($test) -match '^CodexPetTest-[0-9a-f]{32}$' -and (Test-Path -LiteralPath $test)){
        Remove-Item -LiteralPath $test -Recurse -Force
    }
}
