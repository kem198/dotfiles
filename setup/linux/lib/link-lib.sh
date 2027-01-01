#!/bin/bash
# リンク作成の共通処理。link.sh と link-systemd.sh から読み込む。
# 呼び出し側で DRY_RUN (1 なら変更しない) を設定する。

LINK_RESULTS=()
LINK_REPORTED_DIRS=()

function link_report {
    LINK_RESULTS+=("$1")
    echo "$1"
}

function link_summary {
    echo
    if [[ "${DRY_RUN:-0}" == "1" ]]; then
        echo "Dry run: nothing was changed."
    fi
    echo "Results: ${#LINK_RESULTS[@]} items"
    if [[ ${#LINK_RESULTS[@]} -gt 0 ]]; then
        printf '%s\n' "${LINK_RESULTS[@]}" | cut -d: -f1 | sort | uniq -c | sed 's/^ */  /'
    fi
}

# 親ディレクトリを作る。dry-run では作らない
function ensure_dir {
    local dir="$1"
    if [[ -d "$dir" ]]; then
        return 0
    fi
    if [[ "${DRY_RUN:-0}" == "1" ]]; then
        # 同じディレクトリの予定は 1 回だけ出す
        local reported
        for reported in "${LINK_REPORTED_DIRS[@]}"; do
            if [[ "$reported" == "$dir" ]]; then
                return 0
            fi
        done
        LINK_REPORTED_DIRS+=("$dir")
        link_report "WOULD CREATE DIR: $dir"
        return 0
    fi
    mkdir -p "$dir"
}

# 無ければ example をコピーする。既存ファイルは上書きしない
function copy_if_missing {
    local src="$1"
    local dst="$2"
    if [[ -e "$dst" ]]; then
        link_report "UNCHANGED: $dst (already exists)"
        return 0
    fi
    ensure_dir "$(dirname "$dst")"
    if [[ "${DRY_RUN:-0}" == "1" ]]; then
        link_report "WOULD COPY: $src -> $dst"
        return 0
    fi
    cp "$src" "$dst"
    link_report "COPIED: $src -> $dst"
}

# シンボリックリンクを作る。
# 既に同じリンクなら何もしない。別のものがあれば日時付きで退避してから作る
function make_link {
    local src="$1"
    local dst="$2"

    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        link_report "UNCHANGED: $dst"
        return 0
    fi

    ensure_dir "$(dirname "$dst")"
    if [[ "${DRY_RUN:-0}" == "1" ]]; then
        if [[ -e "$dst" || -L "$dst" ]]; then
            link_report "WOULD BACKUP AND LINK: $dst -> $src"
        else
            link_report "WOULD LINK: $dst -> $src"
        fi
        return 0
    fi

    if [[ -e "$dst" || -L "$dst" ]]; then
        local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$backup"
        link_report "BACKUP: $dst -> $backup"
    fi
    ln -s "$src" "$dst"
    link_report "LINKED: $dst -> $src"
}

# --dry-run を解釈する。未知の引数は使い方を出して終了する
function parse_link_args {
    DRY_RUN=0
    local arg
    for arg in "$@"; do
        case "$arg" in
            --dry-run)
                DRY_RUN=1
                ;;
            -h|--help)
                echo "Usage: $0 [--dry-run]"
                exit 0
                ;;
            *)
                echo "Unknown argument: $arg" >&2
                echo "Usage: $0 [--dry-run]" >&2
                exit 1
                ;;
        esac
    done
}
