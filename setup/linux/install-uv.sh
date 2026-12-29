#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

# Python バージョン・パッケージ管理 uv インストール
# https://docs.astral.sh/uv/getting-started/installation/
# 配置先は ~/.local/bin で、PATH は .zshenv で通っている。
# シェル設定は dotfiles 側で持つため、インストーラーには触らせない。

function main {
    cd

    # 公式インストーラーを実行
    curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh
    "$HOME/.local/bin/uv" --version

    set +x
    echo
    echo "Finished: $0"
    echo
    echo "Please restart your shell or run:"
    echo "  $ source ~/.zshenv"
    echo
    echo "Then, install Python:"
    echo
    echo "  $ uv python list"
    echo "  $ uv python install X.Y.Z"
    echo "  $ uv python pin X.Y.Z"
}

main
