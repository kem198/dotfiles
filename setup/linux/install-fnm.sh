#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/lib/header.sh" "Run: $0"

# Node.js バージョン管理 fnm インストール
# https://github.com/Schniz/fnm#using-a-script-macoslinux
# シェル設定は dotfiles の env.zsh で行うため、インストーラーには触らせない。

function main {
    cd

    # setup.sh から毎回呼ばれるため、導入済みなら入れ直さない。
    local fnm_bin="${XDG_DATA_HOME:-$HOME/.local/share}/fnm/fnm"
    if [[ -x "$fnm_bin" ]]; then
        echo "fnm is already installed."
        "$fnm_bin" --version
        return
    fi

    # 公式インストーラーを一時ファイルへ落としてから実行する。
    # curl | bash は接続が切れた時に途中まで実行される恐れがあるため。
    # EXIT trap から参照するため、local にはしない。
    installer="$(mktemp)"
    trap 'rm -f "$installer"' EXIT
    curl -fsSL https://fnm.vercel.app/install -o "$installer"
    bash "$installer" --skip-shell
    "$fnm_bin" --version

    set +x
    echo
    echo "Finished: $0"
    echo
    echo "Please restart your shell or run:"
    echo "  $ source ~/.config/zsh/env.zsh"
    echo
    echo "Then, install Node.js:"
    echo
    echo "  $ fnm list-remote"
    echo "  $ fnm install --lts"
    echo "  $ fnm install X.Y.Z"
    echo "  $ fnm list"
    echo
    echo "Set global version and check:"
    echo
    echo "  $ fnm default X.Y.Z"
    echo "  $ node --version"
}

main
