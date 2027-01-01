#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/lib/header.sh" "Run: $0"

# 固定する Sheldon の版。上げる時はここだけ変える
SHELDON_VERSION="0.8.6"

function main {
    if [ ! -e ~/.local/bin/sheldon ]; then
        # https://sheldon.cli.rs/Installation.html
        # インストーラーは一時ファイルへ落としてから実行する
        # EXIT trap から参照するため、local にはしない。
        installer="$(mktemp)"
        trap 'rm -f "$installer"' EXIT
        curl --proto '=https' -fLsS https://rossmacarthur.github.io/install/crate.sh -o "$installer"
        bash "$installer" --repo rossmacarthur/sheldon --tag "$SHELDON_VERSION" --to "${HOME}/.local/bin"
    fi

    # 入っている版が固定した版と合うか確認する
    local installed
    installed="$("${HOME}/.local/bin/sheldon" --version)"
    # 出力は "sheldon 0.8.6" の形。末尾の版だけを取り出して比べる
    if [[ "${installed##* }" != "$SHELDON_VERSION" ]]; then
        echo "Sheldon の版が固定値と違う: 入っているのは $installed、固定値は $SHELDON_VERSION" >&2
        echo "更新する場合は ~/.local/bin/sheldon を消して再実行する" >&2
        exit 1
    fi

    set +x
    echo
    echo "Finished: $0"
}

main
