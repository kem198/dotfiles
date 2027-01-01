#!/bin/bash

set -euo pipefail

# コマンドのトレースは、秘密情報を含む値まで表示する可能性があるため明示時のみ有効化する。
if [[ "${DOTFILES_DEBUG:-}" == "1" ]]; then
    set -x
fi
bash "${HOME}/dotfiles/setup/linux/lib/header.sh" "Run: $0"

# shellcheck source=setup/linux/lib/link-lib.sh
source "${HOME}/dotfiles/setup/linux/lib/link-lib.sh"
parse_link_args "$@"

DOTFILES_DIR="${HOME}/dotfiles"

function link_code {
    make_link "$DOTFILES_DIR/config/windows/Code/User/settings.json" "$HOME/.config/Code/User/settings.json"
    make_link "$DOTFILES_DIR/config/windows/Code/User/keybindings.json" "$HOME/.config/Code/User/keybindings.json"
    make_link "$DOTFILES_DIR/config/windows/Code/User/snippets/markdown.json" "$HOME/.config/Code/User/snippets/markdown.json"
}

function link_git {
    # 個人設定が無ければ example をコピーする。値の入力は手作業
    copy_if_missing "$DOTFILES_DIR/config/unix/git/local.example" "$DOTFILES_DIR/config/unix/git/local"

    make_link "$DOTFILES_DIR/config/unix/git/config" "$HOME/.config/git/config"
    make_link "$DOTFILES_DIR/config/unix/git/local" "$HOME/.config/git/local"
    make_link "$DOTFILES_DIR/config/unix/git/ignore" "$HOME/.config/git/ignore"
}

function link_myscripts {
    local dotfiles_bin="$DOTFILES_DIR/bin"
    local local_bin="$HOME/.local/bin"

    # 自作コマンドすべてへ実行権限を付与
    if [[ "${DRY_RUN:-0}" != "1" ]]; then
        chmod -R +x "$dotfiles_bin"
    fi

    local file
    for file in "$dotfiles_bin"/*; do
        if [[ -f "$file" ]]; then
            make_link "$file" "$local_bin/$(basename "$file")"
        fi
    done
}

function link_sheldon {
    make_link "$DOTFILES_DIR/config/unix/sheldon/plugins.toml" "$HOME/.config/sheldon/plugins.toml"
}

function link_xremap {
    make_link "$DOTFILES_DIR/config/unix/xremap/config.yml" "$HOME/.config/xremap/config.yml"
}

function link_zsh {
    # 個人設定が無ければ example をコピーする。値の入力は手作業
    copy_if_missing "$DOTFILES_DIR/config/unix/zsh/local.zsh.example" "$DOTFILES_DIR/config/unix/zsh/local.zsh"

    make_link "$DOTFILES_DIR/config/unix/zsh/.zshenv" "$HOME/.zshenv"

    # 対象を明示する。example はテンプレートなのでリンクしない
    local name
    for name in .zshrc alias.zsh env.zsh local.zsh option.sync.zsh theme.sync.zsh; do
        make_link "$DOTFILES_DIR/config/unix/zsh/$name" "$HOME/.config/zsh/$name"
    done
}

function link_wsl {
    if [ -d "/mnt/c/Users/$USER" ]; then
        ensure_dir "/mnt/c/Users/$USER/works/notes"
        make_link "/mnt/c/Users/$USER/works/notes" "$HOME/works/notes"
    fi
}

function main {
    link_code
    link_git
    link_myscripts
    link_sheldon
    link_zsh

    # 環境ごとの実行。xremap は独立 Ubuntu 用で WSL ではリンクしない
    if [[ "$(uname -r)" == *microsoft* ]]; then
        link_wsl
    else
        link_xremap
    fi

    link_summary
    set +x
    echo
    echo "Finished: $0"
}

main
