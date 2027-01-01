# VS Code の拡張機能をインストールするスクリプト (Windows)
# 一覧は config/windows/Code/extensions (Linux / WSL 側と共用)
#
# 実行
# powershell -ExecutionPolicy Bypass -File "$HOME\dotfiles\setup\windows\install-vscode-extensions.ps1"

# エラーが発生した時点で処理を中断する
$ErrorActionPreference = 'Stop'
# code の成否は終了コードで判定するため、失敗で中断しない
$PSNativeCommandUseErrorActionPreference = $false

function main {
    $extensionsPath = Join-Path $HOME 'dotfiles\config\windows\Code\extensions'
    $extensions = @(Get-Content -LiteralPath $extensionsPath | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })

    if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
        throw 'code コマンドが見つかりません。VS Code をインストールして PATH を通してください。'
    }

    # インストール済みの拡張は飛ばす
    $installed = @(code --list-extensions)
    if ($LASTEXITCODE -ne 0) {
        throw 'code --list-extensions に失敗しました。'
    }

    $index = 0
    $results = foreach ($extension in $extensions) {
        $index++
        Write-Host "`n[$index/$($extensions.Count)] $extension" -ForegroundColor Cyan
        if ($installed -contains $extension) {
            Write-Host 'インストール済み'
            [PSCustomObject]@{ Extension = $extension; Status = 'Installed' }
            continue
        }
        code --install-extension $extension | Out-Host
        $status = if ($LASTEXITCODE -eq 0) { 'Succeeded' } else { 'Failed' }
        [PSCustomObject]@{ Extension = $extension; Status = $status }
    }

    $succeeded = @($results | Where-Object { $_.Status -eq 'Succeeded' })
    $already = @($results | Where-Object { $_.Status -eq 'Installed' })
    $failed = @($results | Where-Object { $_.Status -eq 'Failed' })
    Write-Host ''
    Write-Host "成功: $($succeeded.Count) 件 / インストール済み: $($already.Count) 件 / 失敗: $($failed.Count) 件"
    foreach ($result in $failed) {
        Write-Host "失敗: $($result.Extension)"
    }
    # コンソールごと閉じないよう、exit ではなく throw で知らせる
    if ($failed.Count -gt 0) {
        throw 'いくつかの拡張機能のインストールに失敗しました。'
    }
}

main
