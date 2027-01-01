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

function link_systemd {
    # 個人設定が無ければ example をコピーする。ユーザー名の入力は手作業
    copy_if_missing \
        "$DOTFILES_DIR/config/unix/systemd/user/xremap.service.example" \
        "$DOTFILES_DIR/config/unix/systemd/user/xremap.service"

    make_link \
        "$DOTFILES_DIR/config/unix/systemd/user/xremap.service" \
        "$HOME/.config/systemd/user/xremap.service"
}

function main {
    link_systemd

    link_summary
    set +x
    echo
    echo "Finished: $0"
    echo "Please enter your user name to service files."
    echo "  $ vim ~/.config/systemd/user/xremap.service"
    echo
    echo "Enable service"
    echo "  $ systemctl --user enable xremap"
    echo
    echo "Next, Please reboot host."
}

main
