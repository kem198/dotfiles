#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

function main {

    # インストールするパッケージの配列を定義
    local packages=(
        "visual-studio-code-bin"
        "google-chrome"
        "aur/ttf-hackgen"
        "xremap-kde-bin"
    )

    # パッケージリストの取得・既存パッケージの更新
    yay -Syu --noconfirm

    # インストール
    yay -S --noconfirm "${packages[@]}"

    set +x
    echo
    echo "Finished: $0"
}

main
