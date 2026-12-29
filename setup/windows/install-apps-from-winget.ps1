# エラーが発生した時点で処理を中断する
$ErrorActionPreference = 'Stop'

function main {
    # インストールするアプリケーションのハッシュテーブルを定義
    $APPS = @(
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
        'Insecure.Npcap' # Wireshark が依存している
        'LINE.LINE'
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
    )

    # winget のソースを更新
    winget source update

    # winget リポジトリからインストール
    # -s                          : ソースを指定するオプション
    # -e                          : クエリで正確な文字列を使用するオプション
    # --id                        : インストールをアプリケーションの ID に限定するオプション
    # --accept-source-agreements  : ソースの使用許諾契約に同意するオプション
    # --accept-package-agreements : パッケージの使用許諾契約に同意するオプション
    foreach ($app in $APPS)
    {
        winget install -s winget -e --id $app --accept-source-agreements --accept-package-agreements
    }
}

main
