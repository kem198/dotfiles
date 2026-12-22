#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

# Node.js インストール
# https://github.com/nvm-sh/nvm?tab=readme-ov-file#install--update-script

function main {
    cd

    # 公式インストーラーを実行
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
    nvm --version

    set +x
    echo
    echo "Finished: $0"
    echo
    echo "Please install Node.js:
    echo
    echo "  $ nvm ls-remote"
    echo "  $ nvm install --lts"
    echo "  $ nvm install X.Y.Z"
    echo "  $ nvm ls"
    echo
    echo "Set global version and check:
    echo
    echo "  $ nvm use X.Y.Z"
    echo "  $ node --version"
}

main
