#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/header.sh" "Run: $0"

function main {
    local LOCAL_BIN="$HOME/.local/bin"
    mkdir -p "$LOCAL_BIN"

    # Neos21/google-translator
    # curl https://raw.githubusercontent.com/Neos21/google-translator/master/gtr.bash > "$LOCAL_BIN/gtr"

    # すべて実行権限を付与
    chmod -R +x "$LOCAL_BIN"

    set +x
    echo
    echo "Finished: $0"
}

main
