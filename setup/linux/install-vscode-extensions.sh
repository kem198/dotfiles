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
    # setup.sh から呼ばれるため、code が無い環境では落とさずに飛ばす。
    if ! command -v code > /dev/null 2>&1; then
        echo "code コマンドが見つからないため、VS Code 拡張導入を飛ばします。"
        echo "VS Code を入れて PATH を通してから次を実行してください:"
        echo "  $ bash ~/dotfiles/setup/linux/install-vscode-extensions.sh"
        return
    fi

    # インストール済みの拡張は飛ばす。ID の大文字小文字は区別しない。
    local installed
    installed="$(code --list-extensions | tr '[:upper:]' '[:lower:]')"

    local succeeded=0 already=0 failed=0
    while IFS= read -r line || [[ -n "$line" ]]; do
        # CRLF で保存されていた場合に備えて末尾の \r を除去し、空行は飛ばす
        line="${line%$'\r'}"
        [[ -z "$line" ]] && continue
        if grep -qxF "$(echo "$line" | tr '[:upper:]' '[:lower:]')" <<< "$installed"; then
            already=$((already + 1))
            continue
        fi
        if code --install-extension "$line"; then
            succeeded=$((succeeded + 1))
        else
            echo "失敗: $line"
            failed=$((failed + 1))
        fi
    done < ~/dotfiles/config/windows/Code/extensions

    set +x
    echo
    echo "成功: ${succeeded} 件 / インストール済み: ${already} 件 / 失敗: ${failed} 件"
    echo "Finished: $0"
    [[ "$failed" -eq 0 ]]
}

main
