<!-- omit in toc -->
# dotfiles

Windows / WSL の開発環境の設定ファイル集。

<!-- omit in toc -->
## TOC

- [構成](#構成)
- [Setup](#setup)
    - [Ubuntu](#ubuntu)
    - [Windows](#windows)
    - [WSL](#wsl)
    - [MacOS](#macos)
- [Tips](#tips)
    - [ホワイトリスト形式の .gitignore](#ホワイトリスト形式の-gitignore)
    - [Git のキャッシュ削除手順](#git-のキャッシュ削除手順)
    - [PowerShell でスクリプトを実行する](#powershell-でスクリプトを実行する)
    - [Windows Terminal の GUID 復元手順](#windows-terminal-の-guid-復元手順)
    - [CapsLock を F13 にする手順](#capslock-を-f13-にする手順)
- [Reference](#reference)

## 構成

役割別に分け、設定の中だけ環境で分ける。

- `config/unix/` — Unix 系 (WSL / Linux / macOS) の設定。zsh、sheldon、git、systemd、xremap、brewfile
- `config/windows/` — Windows の設定。Code、Microsoft.WindowsTerminal、WindowsPowerShell、autohotkey、VIA、WinMerge
- `config/web/` — OS に関係ないもの。Stylus の CSS など
- `bin/` — 自作コマンド。ホーム側では `~/.local/bin` へリンクする
- `setup/` — 導入とリンク。`setup/linux/` と `setup/windows/`
    - `setup/linux/setup.sh` — Linux 側の入口。パッケージ、Sheldon、fnm、uv、リンク、VS Code 拡張を順に実行する
    - `setup/linux/install-packages.sh` / `install-sheldon.sh` / `install-fnm.sh` / `install-uv.sh` / `link.sh` / `install-vscode-extensions.sh` — 入口から呼ばれる子。単独でも実行できる
    - `setup/linux/install-language-pack-ja.sh` / `link-systemd.sh` — 入口に含まれない任意実行
    - `setup/linux/lib/` — 直接実行しない部品 (`header.sh`、`link-lib.sh`)
    - `setup/windows/setup.ps1` — Windows 側の入口。アプリ導入、リンク作成、VS Code 拡張導入を順に実行する
    - `setup/windows/install-apps.ps1` / `link.ps1` / `install-vscode-extensions.ps1` — 入口から呼ばれる子。単独でも実行できる
    - `setup/windows/download-apps.ps1` / CapsLock のレジストリ — 入口に含まれない手作業
- `scripts/` — 日常実行用スクリプト
- `docs/inventory.md` — 台帳。対象ごとの状態と配置方法

git の設定は実配置が WSL 側にあり、Windows 側はリンクで借りている。

## Setup

### Ubuntu

```shell
# sudo と git が無ければ入れる
apt-get update && apt-get install -y sudo git

git clone --recursive https://github.com/kem198/dotfiles.git ~/dotfiles
bash ~/dotfiles/setup/linux/setup.sh
```

### Windows

1. 管理者権限で Windows PowerShell を起動する。
2. dotfiles を取得する。Git が無ければ `winget install -e --id Git.Git` で入れる。

    ```powershell
    git clone --recursive https://github.com/kem198/dotfiles.git "$HOME\dotfiles"
    ```

3. セットアップを実行する。アプリ導入、リンク作成、VS Code 拡張導入を順に行う。

    ```powershell
    powershell -ExecutionPolicy Bypass -File "$HOME\dotfiles\setup\windows\setup.ps1"
    ```

4. 直接ダウンロード (`setup/windows/download-apps.ps1`) と CapsLock のレジストリは手作業で、必要に応じて実行する。

### WSL

1. 管理者権限で Windows PowerShell を起動し、WSL をインストールする。

    ```powershell
    wsl --install
    ```

    - 参考) [WSL のインストール | Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/wsl/install)

2. WSL のホームディレクトリで Ubuntu の手順を実行する。

### MacOS

次触った時に書く。

## Tips

### ホワイトリスト形式の .gitignore

`.gitignore` はホワイトリスト形式で、指定したファイルだけが Git の管理下に入る。秘匿すべき情報の誤コミットを防ぐため。

### Git のキャッシュ削除手順

追跡対象を変えた時は、Git のキャッシュを消して張り直す。

```shell
cd ~/dotfiles
git rm --cached -r .
git add -vA
git status -s
git commit -m '[commit comments]'
```

### PowerShell でスクリプトを実行する

既定では `.ps1` を実行できない。プロセス内だけ実行ポリシーを変えるか、`-ExecutionPolicy Bypass` を付けて実行する。

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
```

### Windows Terminal の GUID 復元手順

設定ファイルの上書きで WSL のプロファイル GUID が変わり、実行できなくなる場合がある。その場合は上書き前の GUID を復元する。

1. `Ctrl + ,` で設定を開く。
2. `新しいプロファイルを追加します` を選択する。
3. `プロファイルを複製する` から `Ubuntu` など目的のプロファイルを選んで `複製` をクリックする。
4. 複製されたプロファイルの GUID を既存のプロファイルへ記述する。

### CapsLock を F13 にする手順

AutoHotkey の入口として、CapsLock を F13 に割り当てる。レジストリ変更なので、適用前に現在の `Scancode Map` の有無を確認し、戻し方を把握してから行う。

1. 現在の値を確認する。管理者権限の PowerShell で次を実行し、値が表示されれば控える (何も表示されなければ未設定)。

    ```powershell
    Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Keyboard Layout' -Name 'Scancode Map' -ErrorAction SilentlyContinue
    ```

2. [setup/windows/capslock-to-f13.reg](setup/windows/capslock-to-f13.reg) をダブルクリックして適用する (管理者権限の確認が出る)。
3. 再起動する。再起動後に CapsLock が F13 として効く。

戻す場合は [setup/windows/capslock-to-f13-revert.reg](setup/windows/capslock-to-f13-revert.reg) を適用して再起動する。`Scancode Map` 自体を削除するので、他のキー割り当ても一緒に消える点に注意する。手順 1 で控えた値がある場合は、その値へ戻す。

## Reference

<!-- omit in toc -->
### dotfiles

- [ようこそdotfilesの世界へ \#Vim - Qiita](https://qiita.com/yutkat/items/c6c7584d9795799ee164)
- [Windows と Mac で開発環境を揃える Tips 集 - Neo's World](https://neos21.net/tech/programming/windows-mac-environment.html)
- [dotfilesのこだわりを晒す - エムスリーテックブログ](https://www.m3tech.blog/entry/dotfiles-bonsai)
- [dotfilesのすゝめ \| kouki’s blog > CI](https://blog.kmdkuk.com/2022/07/16/dotfilesのすゝめ.html)

<!-- omit in toc -->
### XDG Base Directory

- [XDG Base Directory - ArchWiki](https://wiki.archlinux.jp/index.php/XDG_Base_Directory)
- [Dotfiles の整頓とバージョン管理：XDG Base Directory Specification と YADM の活用ガイド \#dotfiles - Qiita](https://qiita.com/LuckyWindsck/items/ef8ae12a3450344d8902)

<!-- omit in toc -->
### zsh

- [Introduction - sheldon docs](https://sheldon.cli.rs/Introduction.html)
- [高速で設定しやすいZsh/BashプラグインマネージャーSheldonの紹介](https://zenn.dev/ganta/articles/e1e0746136ce67)
- [zsh で使う plugin manager を sheldon に移行 – ぶっちろぐ](https://bucci.bp7.org/archives/48515/)
- [zsh設定ファイル（.zshrc）を分割する - fnwiya's quine](https://fnwiya.hatenablog.com/entry/2015/11/03/191902)

<!-- omit in toc -->
### shell script

- [シェルスクリプトを高級言語のような書き味に近づける Tips 集](https://sousaku-memo.net/php-system/1817)
- [使いやすいシェルスクリプトを書く \| Taichi Nakashima](https://deeeet.com/writing/2014/05/18/shell-template/)
- [初心者向け、「上手い」シェルスクリプトの書き方メモ \#初心者 - Qiita](https://qiita.com/m-yamashita/items/889c116b92dc0bf4ea7d)
- [bashのヒアドキュメントを活用する \#Bash - Qiita](https://qiita.com/take4s5i/items/e207cee4fb04385a9952)

<!-- omit in toc -->
### Windows PowerShell

- [実行ポリシーについて - PowerShell \| Microsoft Learn](https://learn.microsoft.com/ja-jp/powershell/module/microsoft.powershell.core/about/about_execution_policies?view=powershell-7.3)
- [Set-ExecutionPolicy (Microsoft.PowerShell.Security) - PowerShell \| Microsoft Learn](https://learn.microsoft.com/ja-jp/powershell/module/microsoft.powershell.security/set-executionpolicy?view=powershell-7.3)
- [PowerShellでこのシステムではスクリプトの実行が無効になっているため、ファイル hoge.ps1 を読み込むことができません。となったときの対応方法 \#Windows10 - Qiita](https://qiita.com/ponsuke0531/items/4629626a3e84bcd9398f)
- [PowerShellの.bashrc的な設定ファイルこと$Profileについての紹介 \#PowerShell - Qiita](https://qiita.com/smicle/items/0ca4e6ae14ea92000d18)

<!-- omit in toc -->
### Git

- [Git - Git の設定](https://git-scm.com/book/ja/v2/Git-のカスタマイズ-Git-の設定)
- [github/gitignore: A collection of useful .gitignore templates](https://github.com/github/gitignore)
- [gitignoreのホワイトリストの書き方 \#Git - Qiita](https://qiita.com/sventouz/items/574bd67c7e43fff10546)
- [最低限しておくといいgitconfigの設定 \#Git - Qiita](https://qiita.com/hayamofu/items/d8103e789196bcd8b489)
- [.gitconfigにinclude書くと捗る - 時計を壊せ](https://techblog.karupas.org/entry/2012/07/19/190313)

<!-- omit in toc -->
### AutoHotKey v2

- [クイックリファレンス｜AutoHotkey v2](https://ahkscript.github.io/ja/docs/v2/)
- [k-ayaki/IMEv2.ahk](https://github.com/k-ayaki/IMEv2.ahk/tree/master)
- [AutoHotKey : Google Chrome専用スクリプト - imani-cの日記](https://imani-c.hatenablog.com/entry/2023/01/29/141328)
- [IME制御 - eamat @Cabinet - atwiki（アットウィキ）](https://w.atwiki.jp/eamat/pages/17.html)
- [Autohotkey v2.0のIME制御用 関数群 IMEv2.ahk \#AutoHotkey - Qiita](https://qiita.com/kenichiro_ayaki/items/d55005df2787da725c6f)
- [WindowsのAlt空打ちで日本語入力(IME)を切り替えるツールを作った - karakaram-blog](https://www.karakaram.com/alt-ime-on-off/)
- [kskmori/US-AltIME.ahk](https://github.com/kskmori/US-AltIME.ahk/tree/main)
- [AutoHotkey：キー押しっぱなし病・ホットキーすり抜け病対策の研究](https://did2memo.net/2013/10/03/autohotkey-ctrl-key-is-stuck/)
- [快適キーボード操作のためのキーカスタマイズ 〜AutoHotKeyのキー押しっぱなし問題とScrollLockの非推奨～ \| さくらのナレッジ](https://knowledge.sakura.ad.jp/25827/#F13F24)
- [AutoHotkey スレッド part30](https://egg.5ch.net/test/read.cgi/software/1644313099/) > `>>770`

<!-- omit in toc -->
### xremap

- [k0kubun/xremap: Key remapper for X11 and Wayland](https://github.com/k0kubun/xremap)
    - [xremap/example/emacs.yml at master · k0kubun/xremap](https://github.com/k0kubun/xremap/blob/master/example/emacs.yml)
- [Linux用キーリマッパーxremapをRustで書き直した - k0kubun's blog](https://k0kubun.hatenablog.com/entry/xremap)
- [evdev/src/scancodes.rs at 1d020f11b283b0648427a2844b6b980f1a268221 · emberian/evdev](https://github.com/emberian/evdev/blob/1d020f11b283b0648427a2844b6b980f1a268221/src/scancodes.rs#L26-L572)
- [SandSをLinuxでやってる人はxremapを導入してxmodmapとxcapeを捨ててください - Lambdaカクテル](https://blog.3qe.us/entry/2023/12/25/201605)
- [xremapを利用して特殊なショートカットをマッピングしてみる（Alt+c → Shift+Ctrl+c など ) – Roguer](https://roguer.info/2023/02/12/9136/)
- [xremap + wayland + KDE6でキーリマップしよう \#Linux - Qiita](https://qiita.com/ys-clarry/items/9d5c20dc9d62a5f88ffd)

<!-- omit in toc -->
### CI

- [GitHub Actions のクイックスタート - GitHub Docs](https://docs.github.com/ja/actions/quickstart)
- [dotfilesのすゝめ \| kouki’s blog > CI](https://blog.kmdkuk.com/2022/07/16/dotfilesのすゝめ.html#ci)

この他、処理ごとの参考文献は各スクリプトにコメントで記載しています。
