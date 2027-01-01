
#Requires -Version 5.1

<#
.EXECUTE (on WSL)
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$(wslpath -w "$PWD/clean-browser-cache.ps1")"

.SYNOPSIS
    Brave / Microsoft Edge / Google Chrome cache cleanup

.DESCRIPTION
    - Checks whether each browser is running
    - Cleans cache directories across all browser profiles
    - Preserves cookies, history, passwords, extensions and settings
    - Reports deleted cache size
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = "Continue"

# Preview without deleting: .\clean-browser-cache.ps1 -WhatIf
$script:failed = 0

function Get-DirectorySize {
    param([string]$Path)

    if (!(Test-Path -LiteralPath $Path)) {
        return [long]0
    }

    $files = Get-ChildItem -LiteralPath $Path -File -Recurse -Force `
        -ErrorAction SilentlyContinue

    $size = ($files | Measure-Object -Property Length -Sum).Sum

    if ($null -eq $size) {
        return [long]0
    }

    return [long]$size
}

function Format-Size {
    param([long]$Bytes)

    if ($Bytes -ge 1GB) {
        return "{0:N2} GB" -f ($Bytes / 1GB)
    }

    return "{0:N2} MB" -f ($Bytes / 1MB)
}

function Remove-CacheDirectory {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param([string]$Path)

    if (!(Test-Path -LiteralPath $Path)) {
        return [long]0
    }

    $before = Get-DirectorySize $Path

    try {
        if (-not $PSCmdlet.ShouldProcess($Path, "Delete cache")) {
            return $before
        }

        Remove-Item -LiteralPath $Path -Recurse -Force -ErrorAction Stop

        Write-Host "[DELETED] $Path ($(Format-Size $before))" `
            -ForegroundColor Green

        return $before
    }
    catch {
        $script:failed++
        Write-Warning "Failed: $Path"
        Write-Warning "Reason: $($_.Exception.Message)"
        return [long]0
    }
}

function Clean-Browser {
    param(
        [string]$Name,
        [string]$ProcessName,
        [string]$UserDataPath
    )

    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host " $Name" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    # Check browser process
    $processes = @(Get-Process -Name $ProcessName -ErrorAction SilentlyContinue)

    if ($processes.Count -gt 0) {
        Write-Warning "$Name is running. Close it before cleanup."
        return
    }

    if (!(Test-Path -LiteralPath $UserDataPath)) {
        Write-Host "[SKIP] Browser not installed or profile not found."
        return
    }

    [long]$totalFreed = 0

    # Cache directories inside each profile
    $cacheNames = @(
        "Cache"
        "Code Cache"
        "GPUCache"
        "DawnCache"
        "Service Worker\CacheStorage"
        "Service Worker\ScriptCache"
    )

    $profiles = Get-ChildItem -LiteralPath $UserDataPath `
        -Directory -Force -ErrorAction SilentlyContinue |
        Where-Object {
            $_.Name -match '^(Default|Profile \d+|Guest Profile|System Profile)$'
        }

    foreach ($profile in $profiles) {
        Write-Host "`nProfile: $($profile.Name)" -ForegroundColor Yellow

        foreach ($cacheName in $cacheNames) {
            $cachePath = Join-Path $profile.FullName $cacheName

            $totalFreed += Remove-CacheDirectory $cachePath
        }
    }

    # Browser-wide graphics cache
    $globalCacheNames = @(
        "ShaderCache"
        "GrShaderCache"
        "GraphiteDawnCache"
        "DawnCache"
    )

    foreach ($cacheName in $globalCacheNames) {
        $cachePath = Join-Path $UserDataPath $cacheName

        $totalFreed += Remove-CacheDirectory $cachePath
    }

    Write-Host "`n$Name result:" -ForegroundColor Cyan
    Write-Host "Freed: $(Format-Size $totalFreed)" -ForegroundColor Green
}

# ========================================
# Browser definitions
# ========================================

$browserConfigs = @(
    @{
        Name = "Brave"
        Process = "brave"
        Path = "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data"
    },
    @{
        Name = "Microsoft Edge"
        Process = "msedge"
        Path = "$env:LOCALAPPDATA\Microsoft\Edge\User Data"
    },
    @{
        Name = "Google Chrome"
        Process = "chrome"
        Path = "$env:LOCALAPPDATA\Google\Chrome\User Data"
    }
)

# ========================================
# Execute
# ========================================

Write-Host "`nBrowser Cache Cleanup" -ForegroundColor Cyan

if ($WhatIfPreference) {
    Write-Host "MODE: WHATIF (no deletion)" -ForegroundColor Yellow
}
else {
    Write-Host "MODE: DELETE" -ForegroundColor Green
}

[long]$grandTotal = 0

foreach ($browser in $browserConfigs) {
    Clean-Browser `
        -Name $browser.Name `
        -ProcessName $browser.Process `
        -UserDataPath $browser.Path
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " Cleanup finished" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Failed: $script:failed"
if ($script:failed -gt 0) { exit 1 }
