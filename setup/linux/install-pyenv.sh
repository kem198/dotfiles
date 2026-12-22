#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

# Reference:
# [pyenv/pyenv > Automatic installer](https://github.com/pyenv/pyenv?tab=readme-ov-file#automatic-installer)

function main {
    cd

    # 公式インストーラーを実行
    curl https://pyenv.run | bash
    pyenv --version

    set +x
    echo
    echo "Finished: $0"
    echo
    echo "Please install Python:
    echo
    echo "  $ pyenv install -l"
    echo "  $ pyenv install X.Y.Z"
    echo "  $ pyenv versions"
    echo
    echo "Set global version and check:
    echo
    echo "  $ pyenv global X.Y.Z"
    echo "  $ python --version"
}

main
