# WSL 等の UTF-8 端末でも winget の出力が化けないよう、コンソールを UTF-8 にする
try
{
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
}
catch
{
    # コンソールが無い環境では何もしない
}

# エラーが発生した時点で処理を中断する
$ErrorActionPreference = 'Stop'
# winget の成否は終了コードで判定するため、失敗で中断しない
$PSNativeCommandUseErrorActionPreference = $false

function Install-Apps {
    param(
        [string]$Source,
        [string[]]$Apps
    )

    $index = 0
    $results = foreach ($app in $Apps)
    {
        $index++
        Write-Host "`n[$index/$($Apps.Count)] $app ($Source)" -ForegroundColor Cyan
        # -s                          : ソースを指定するオプション
        # -e                          : クエリで正確な文字列を使用するオプション
        # --id                        : インストールをアプリケーションの ID に限定するオプション
        # --accept-source-agreements  : ソースの使用許諾契約に同意するオプション
        # --accept-package-agreements : パッケージの使用許諾契約に同意するオプション
        # 出力が関数の戻り値に混ざらないよう、表示は Out-Host へ回す
        winget install -s $Source -e --id $app --accept-source-agreements --accept-package-agreements | Out-Host
        $exitCode = $LASTEXITCODE
        # インストール済み・更新なしは失敗として扱わない
        # -1978335189: APPINSTALLER_CLI_ERROR_UPDATE_NOT_APPLICABLE
        # -1978335135: APPINSTALLER_CLI_ERROR_PACKAGE_ALREADY_INSTALLED
        # -1978334963: APPINSTALLER_CLI_ERROR_INSTALL_ALREADY_INSTALLED
        $status = switch ($exitCode)
        {
            0 { 'Succeeded' }
            -1978335189 { 'Installed' }
            -1978335135 { 'Installed' }
            -1978334963 { 'Installed' }
            default { 'Failed' }
        }
        [PSCustomObject]@{ App = $app; Source = $Source; Status = $status; ExitCode = $exitCode }
    }
    return $results
}

function main {
    # winget リポジトリからインストールするアプリケーションの配列を定義
    $WINGET_APPS = @(
        '7zip.7zip'
        'AntibodySoftware.WizTree'
        'ASRock.PolychromeRGB'
        'AutoHotkey.AutoHotkey'
        'Avidemux.Avidemux'
        'Bitwarden.Bitwarden'
        'BlenderFoundation.Blender'
        'Brave.Brave'
        'ClémentGrennerat.ThreeFingerDrag'
        'Discord.Discord'
        'Docker.DockerDesktop'
        'Git.Git'
        'Google.Chrome'
        'Google.GoogleDrive'
        'Google.QuickShare'
        'Logitech.OptionsPlus'
        'Microsoft.PowerToys'
        'Microsoft.VisualStudioCode'
        'Microsoft.WindowsTerminal'
        'NickeManarin.ScreenToGif'
        'Obsidian.Obsidian'
        'OBSProject.OBSStudio'
        'Postman.Postman'
        'sakura-editor.sakura'
        'SoftSea.FreeVideoCompressor'
        'Valve.Steam'
        'Wacom.WacomTabletDriver'
        'WinMerge.WinMerge'
        'WiresharkFoundation.Wireshark'
        'xanderfrangos.twinkletray'
        'yuru7.HackGen'
    )

    # Microsoft Store からインストールするアプリケーションの配列を定義
    $MSSTORE_APPS = @(
        '9NSBB9XTJW86'   # A5:SQL Mk-2
        '9P8JQ0JJSTLL'   # Amazon Kindle: Reading App
        'XPDP32QDDFL4PK' # CLIP STUDIO PAINT
        '9P1TBXR6QDCX'   # HyperX NGENUITY
        '9PKTQ5699M62'   # iCloud
        'XPFCC4CD725961' # LINE Desktop
    )

    # winget のソースを更新
    winget source update

    $results = @(
        Install-Apps -Source winget -Apps $WINGET_APPS
        Install-Apps -Source msstore -Apps $MSSTORE_APPS
    )

    # 結果を集計して表示する
    $installed = @($results | Where-Object { $_.Status -eq 'Installed' })
    $succeeded = @($results | Where-Object { $_.Status -eq 'Succeeded' })
    $failed = @($results | Where-Object { $_.Status -eq 'Failed' })
    Write-Host ''
    Write-Host "成功: $($succeeded.Count) 件 / インストール済み: $($installed.Count) 件 / 失敗: $($failed.Count) 件"
    foreach ($result in $failed)
    {
        Write-Host "失敗: $($result.App) ($($result.Source)、終了コード $($result.ExitCode))"
    }
    # コンソールごと閉じないよう、exit ではなく throw で知らせる
    if ($failed.Count -gt 0)
    {
        throw 'いくつかのアプリケーションのインストールに失敗しました。'
    }
}

main
