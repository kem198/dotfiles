#!/bin/bash
# 引数へ渡した文字列の見出しを出力するスクリプト

# 説明と参考文献は次のスクリプトに記載
#   .local/bin/hr

# example:
#
#   $ bash header.sh "fuga"
#   ======================================...
#   fuga
#   ======================================...

function hr {
    # 非 TTY や TERM 未設定では tput が失敗するので 80 桁に倒す
    local cols
    cols="$(tput cols 2>/dev/null || echo 80)"
    yes '=' | head -n "$cols" | tr -d '\n' | awk '1'
}

function main {
    hr
    echo "$1"
    hr
}

main "$@"
