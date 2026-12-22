#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

function main {
    # パッケージリストの取得・既存パッケージの更新
    sudo apt-get update && sudo apt-get upgrade -y

    # 日本語言語パックをインストール
    sudo apt-get install -y language-pack-ja

    # 適用
    # sudo update-locale LANG=ja_JP.UTF8

    # 日本語版マニュアルのインストール
    sudo apt-get install -y manpages-ja manpages-ja-dev

    set +x
    echo
    echo "Finished: $0"
}

main
