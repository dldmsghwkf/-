$desktopPath = [Environment]::GetFolderPath([System.Environment+SpecialFolder]::Desktop)
if (-not (Test-Path $desktopPath)) {
    $desktopPath = Join-Path $env:USERPROFILE "Desktop"
}

$appDir = $PSScriptRoot
$shortcutPath = Join-Path $desktopPath "J.A.R.V.I.S..lnk"
$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($shortcutPath)

$sc.TargetPath = Join-Path $appDir "start_jarvis.bat"
$sc.WorkingDirectory = $appDir
$sc.Description = "J.A.R.V.I.S. Iron Man Assistant"
$sc.IconLocation = "imageres.dll, 102"
$sc.Save()

Write-Host "바탕화면 바로가기 업데이트 완료: $shortcutPath"
