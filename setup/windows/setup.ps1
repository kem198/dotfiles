<#
Windows 側のセットアップ入口。

アプリ導入、リンク作成、VS Code 拡張導入を順に実行する。
直接ダウンロード (download-apps.ps1) と CapsLock のレジストリは
手作業のため含めない。

実行 (管理者権限の Windows PowerShell):
powershell -ExecutionPolicy Bypass -File "$HOME\dotfiles\setup\windows\setup.ps1"

-WhatIf を付けると、アプリ導入と拡張導入は飛ばし、リンク作成は予定表示だけになる。
#>
[CmdletBinding(SupportsShouldProcess)]
param()

# エラーが発生した時点で処理を中断する
$ErrorActionPreference = 'Stop'
# 外部コマンドの成否は各スクリプトが終了コードで判定するため、失敗で中断しない
$PSNativeCommandUseErrorActionPreference = $false

function Write-Step {
    param([string]$Message)
    Write-Host ''
    Write-Host ('=' * 80)
    Write-Host $Message
    Write-Host ('=' * 80)
}

function main {
    # リンク作成に管理者権限が要るため、最初に確認する
    $principal = [Security.Principal.WindowsPrincipal]::new(
        [Security.Principal.WindowsIdentity]::GetCurrent())
    if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw '管理者権限で Windows PowerShell を起動してから実行してください。'
    }

    Write-Step 'Install apps (winget / Microsoft Store)'
    if ($PSCmdlet.ShouldProcess('winget / Microsoft Store apps', 'Install')) {
        & (Join-Path $PSScriptRoot 'install-apps.ps1')
    }

    Write-Step 'Create symbolic links'
    & (Join-Path $PSScriptRoot 'link.ps1') -WhatIf:$WhatIfPreference

    Write-Step 'Install VS Code extensions'
    # winget で入れた直後は PATH が古いことがあるため読み直す
    $env:Path = [Environment]::ExpandEnvironmentVariables(
        [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
        [Environment]::GetEnvironmentVariable('Path', 'User'))
    if (-not $PSCmdlet.ShouldProcess('VS Code extensions', 'Install')) {
        # -WhatIf の時は拡張導入も飛ばす
    }
    elseif (Get-Command code -ErrorAction SilentlyContinue) {
        & (Join-Path $PSScriptRoot 'install-vscode-extensions.ps1')
    }
    else {
        Write-Host 'code コマンドが見つからないため、VS Code 拡張導入を飛ばします。'
        Write-Host 'PowerShell を開き直してから次を実行してください:'
        Write-Host '  powershell -ExecutionPolicy Bypass -File "$HOME\dotfiles\setup\windows\install-vscode-extensions.ps1"'
    }

    Write-Step 'Setup completed'
    Write-Host '手作業が残るもの: 直接ダウンロード (download-apps.ps1)、CapsLock を F13 にする手順 (README の Tips)'
}

main
