<#
.EXECUTE (on WSL)
    powershell.exe
    powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1
#>



#Requires -Version 5.1

$ErrorActionPreference = "Continue"

# 管理者権限の確認
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = [Security.Principal.WindowsPrincipal]::new($identity)
$isAdmin = $principal.IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

Write-Host "Administrator: $isAdmin" -ForegroundColor Cyan

function Clean-Directory {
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
            Remove-Item -LiteralPath $target `
                -Recurse -Force -ErrorAction Stop

            Write-Host "[DELETED] $target" -ForegroundColor Green
            $success++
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
}

if (!$isAdmin) {
    Write-Warning "管理者権限ではありません。Windows Tempの削除には管理者権限が必要な場合があります。"
}

Clean-Directory $env:TEMP
Clean-Directory "C:\Windows\Temp"

Write-Host "`nCleanup finished."
