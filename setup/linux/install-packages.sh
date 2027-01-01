#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/lib/header.sh" "Run: $0"

function main {
    # インストールするパッケージ
    # Git は標準リポジトリのものを使う (PPA は使わない)
    local packages=(
        "build-essential"
        "cppcheck"
        "curl"
        "git"
        "jq"
        "openssh-server"
        "pwgen"
        "patch"
        "translate-shell"
        "tree"
        "vim"
        "wget"
        "zsh"
    )

    # パッケージリストの取得。既存パッケージの更新 (OS 更新) はここでは行わない
    sudo apt-get update

    # インストール
    sudo apt-get install -y "${packages[@]}"

    # パッケージのキャッシュを削除
    sudo apt-get autoclean -y

    set +x
    echo
    echo "Finished: $0"
}

main
