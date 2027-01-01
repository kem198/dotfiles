
<#
.EXECUTE (on WSL)
    powershell.exe -ExecutionPolicy Bypass -File .\clean-temp.ps1
#>

#Requires -Version 5.1

[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = "Continue"

# ========================================
# Administrator elevation
# ========================================

$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = [Security.Principal.WindowsPrincipal]::new($identity)

$isAdmin = $principal.IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

if (-not $isAdmin) {
    Write-Host "Requesting administrator privileges..." -ForegroundColor Yellow

    $arguments = '-NoLogo -NoProfile -NoExit -ExecutionPolicy Bypass -File "{0}"' -f $PSCommandPath
    if ($WhatIfPreference) { $arguments += ' -WhatIf' }

    try {
        $process = Start-Process `
            -FilePath "$env:WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe" `
            -Verb RunAs `
            -ArgumentList $arguments `
            -WorkingDirectory $env:TEMP `
            -Wait `
            -PassThru

        exit $process.ExitCode
    }
    catch {
        Write-Error "Administrator elevation failed: $($_.Exception.Message)"
        exit 1
    }
}

Write-Host "Administrator: True" -ForegroundColor Green

# ========================================
# Cleanup
# ========================================

function Clean-Directory {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param([string]$Path)

    Write-Host "`n=== $Path ===" -ForegroundColor Cyan

    if (!(Test-Path -LiteralPath $Path)) {
        Write-Warning "Directory not found"
        return
    }

    $items = @(Get-ChildItem -LiteralPath $Path -Force -ErrorAction SilentlyContinue)

    Write-Host "Items found: $($items.Count)"

    $success = 0
    $failed = 0

    foreach ($item in $items) {
        $target = $item.FullName

        try {
            if ($PSCmdlet.ShouldProcess($target, "Delete")) {
                Remove-Item -LiteralPath $target `
                    -Recurse -Force -ErrorAction Stop

                Write-Host "[DELETED] $target" -ForegroundColor Green
                $success++
            }
        }
        catch {
            Write-Host "[FAILED] $target" -ForegroundColor Red
            Write-Host "  Reason: $($_.Exception.Message)" -ForegroundColor Yellow
            $failed++
        }
    }

    Write-Host "`nResult:"
    Write-Host "Deleted: $success" -ForegroundColor Green
    Write-Host "Failed:  $failed" -ForegroundColor Red

    return $failed
}

# ========================================
# Execute
# ========================================

$failedTotal = 0
$failedTotal += Clean-Directory $env:TEMP
$failedTotal += Clean-Directory "C:\Windows\Temp"

Write-Host "`nCleanup finished. (Failed: $failedTotal)" -ForegroundColor Green
# 昇格したウィンドウが閉じて失敗内容が見えなくならないよう、exit ではなく throw で知らせる
if ($failedTotal -gt 0) { throw 'いくつかのファイルの削除に失敗しました。' }
