<#
.EXECUTE (on WSL)
    powershell.exe
    powershell -ExecutionPolicy Bypass -File .\clear-temp.ps1
#>

Write-Host "Cleaning temporary files..." -ForegroundColor Cyan

$targets = @(
    $env:TEMP
    "C:\Windows\Temp"
)

foreach ($target in $targets) {
    if (Test-Path $target) {
        Get-ChildItem $target -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# Thumbnail cache
Get-ChildItem "$env:LOCALAPPDATA\Microsoft\Windows\Explorer" `
    -Filter "thumbcache*" -ErrorAction SilentlyContinue |
    Remove-Item -Force -ErrorAction SilentlyContinue

Write-Host "Temp cleanup completed." -ForegroundColor Green
