#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/lib/header.sh" "Run: $0"

# VS Code の拡張機能をインストールするスクリプト
# VS Code の拡張機能リストを1行ずつ変数へ代入して code コマンドでインストールする。

# 実行
# $ bash ~/dotfiles/setup/linux/install-vscode-extensions.sh

# 参考
# https://qiita.com/mottox2/items/581869563ce5f427b5f6

function main {
    while IFS= read -r line || [[ -n "$line" ]]; do
        # CRLF で保存されていた場合に備えて末尾の \r を除去し、空行は飛ばす
        line="${line%$'\r'}"
        [[ -z "$line" ]] && continue
        code --install-extension "$line"
    done < ~/dotfiles/config/windows/Code/extensions

    set +x
    echo
    echo "Finished: $0"
}

main
