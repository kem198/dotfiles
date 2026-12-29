# dotfiles 棚卸し台帳

2026-12-22 の決定を反映した台帳。作業方針は [`AGENTS.md`](../AGENTS.md) を正本とし、ここには対象ごとの状態だけを置く。ファイル一覧は持たず、必要なら `git ls-files` で見る。

## まず見る場所

| 状態          | 意味                                                   |
| ------------- | ------------------------------------------------------ |
| 🟢 `active`   | 現在の標準構成。セットアップで再現すべきもの           |
| 🔵 `manual`   | 現行だが、手作業インポート・コピー・適用が必要なもの   |
| 🟡 `optional` | 必要な環境・用途でのみ使うもの                         |
| 🟠 `review`   | 現行か旧環境か、標準構成に含めるか個別確認が必要なもの |
| 🔴 `legacy`   | 終了・旧環境・置換候補。対象ごとに撤去判断する         |
| 🟣 `future`   | 現在未対応で、将来追加候補として材料を残すもの         |

| 標準度        | 意味                                               |
| ------------- | -------------------------------------------------- |
| ⚪ `standard` | 標準そのもの、または標準値を明示したもの           |
| 🟩 `additive` | 標準操作を残したまま近道を追加したもの             |
| 🟧 `personal` | 個人の習慣に寄せたもの。環境が変わると効率が落ちる |
| 🟥 `lock-in`  | その設定・機器・道具がないと作業が止まるもの       |

> [!TIP]
> 普段見る時は、🟠 `review` と 🔴 `legacy` だけ拾えばよい。🟢 `active` は現行構成として維持する。

## 対象別台帳

状態の順に並べている。

| 対象                           | 状態          | 標準度        | OS                      | 種別                 | 配置方法           | 生成元・再生成                                   | 手編集   | 確認事項                                                                                      |
| ------------------------------ | ------------- | ------------- | ----------------------- | -------------------- | ------------------ | ------------------------------------------------ | -------- | --------------------------------------------------------------------------------------------- |
| **AutoHotkey**                 | 🟢 `active`   | 🟧 `personal` | Windows                 | 手書き               | 入口を自動リンク   | —                                                | 可       | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal                                |
| **Git 個人設定 example**       | 🟢 `active`   | ⚪ `standard` | Windows / WSL / Linux   | テンプレート         | 生成して自動リンク | —                                                | 可       | 実ファイルの置き場統一                                                                        |
| **Git 属性**                   | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | Git                | —                                                | 可       | 改行方針確認                                                                                  |
| **Git 設定**                   | 🟢 `active`   | 🟩 `additive` | Windows / WSL / Linux   | 手書き               | 自動リンク         | —                                                | 可       | credential helper の OS 差確認                                                                |
| **GitHub Actions CI**          | 🟢 `active`   | ⚪ `standard` | GitHub                  | 手書き               | 自動実行           | —                                                | 可       | 静的検査・整合性確認へ置き換え済み。一時 HOME のリンク確認はリンク安全化と一緒に後続で追加    |
| **Linux セットアップ入口**     | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 情報漏えい対策は実施済み。OS 更新分離が残る                                                   |
| **Linux リンク**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **Linux 基本パッケージ**       | 🟢 `active`   | ⚪ `standard` | WSL / Linux             | 手書き一覧＋ロジック | setup から実行     | —                                                | 可       | 一覧分離と PPA 確認                                                                           |
| **PowerShell profile**         | 🟢 `active`   | 🟩 `additive` | Windows                 | 手書き               | 自動リンク         | —                                                | 可       | Windows PowerShell / PowerShell 7 の対象確認                                                  |
| **README**                     | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | 入口化し、詳細は docs/ へ分ける予定                                                           |
| **Sheldon**                    | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | プラグイン棚卸し                                                                              |
| **Sheldon 導入**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | バージョン固定・検証                                                                          |
| **VS Code 設定**               | 🟢 `active`   | 🟩 `additive` | Windows / WSL / Linux   | 手書き＋アプリ書換   | 自動リンク         | 手書き＋アプリ書換 / アプリ設定画面または手編集  | 可       | 拡張一覧との整合確認                                                                          |
| **Windows Terminal**           | 🟢 `active`   | 🟩 `additive` | Windows                 | 手書き＋アプリ書換   | 自動リンク         | 手書き＋アプリ書換 / アプリ設定画面または手編集  | 可       | GUID・旧プロファイル確認                                                                      |
| **Windows リンク**             | 🟢 `active`   | 🟧 `personal` | Windows                 | 手書き               | 手作業実行         | —                                                | 可       | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **winget アプリ一覧**          | 🟢 `active`   | ⚪ `standard` | Windows                 | 手書き一覧＋ロジック | 手作業実行         | —                                                | 可       | Windows アプリ取得の優先経路。Windows 側の PowerShell から実行する                                  |
| **zsh 個人設定 example**       | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | テンプレート         | 手作業生成         | —                                                | 可       | 生成手順を自動化するか決定                                                                    |
| **zsh 環境入口**               | 🟢 `active`   | 🟩 `additive` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | XDG 方針維持                                                                                  |
| **zsh 設定**                   | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認                     |
| **エージェント向け指示**       | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | エージェント向け指示の正本。内容を他ファイルへ複製しない                                      |
| **セットアップ見出し**         | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 内部利用           | —                                                | 可       | 非 TTY 対応は低優先                                                                           |
| **ホワイトリスト**             | 🟢 `active`   | 🟩 `additive` | 全環境                  | 手書き               | Git                | —                                                | 可       | 整合性検査を追加済み                                                                          |
| **棚卸し台帳**                 | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | 状態・標準度・生成元の正本。ファイル一覧は持たない                                            |
| **自作コマンド**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 自動リンク         | —                                                | 可       | 各コマンドの現行利用確認                                                                      |
| **Crossnote**                  | 🔵 `manual`   | 🟧 `personal` | Windows / Linux         | 手書き               | 手作業配置         | —                                                | 可       | 現行利用確認                                                                                  |
| **Stylus**                     | 🔵 `manual`   | 🟧 `personal` | ブラウザ                | 手書き               | 手作業インポート   | —                                                | 可       | 対象サイトの現行確認                                                                          |
| **VIA キーマップ**             | 🔵 `manual`   | 🟧 `personal` | Windows / macOS / Linux | エクスポート         | 手作業インポート   | VIA / VIA から再エクスポート                     | 原則不可 | 現行キーボードか確認                                                                          |
| **WSL 設定**                   | 🔵 `manual`   | ⚪ `standard` | Windows                 | 手書き               | 手作業コピー       | —                                                | 可       | mirrored networking の理由を記録                                                              |
| **WinMerge**                   | 🔵 `manual`   | 🟩 `additive` | Windows                 | 手書き               | 手作業配置         | —                                                | 可       | 現行利用確認                                                                                  |
| **YouTube / OBS CSS**          | 🔵 `manual`   | 🟧 `personal` | Windows / ブラウザ      | 手書き               | 手作業配置         | —                                                | 可       | 現行利用確認                                                                                  |
| **CapsLock→F13 レジストリ**    | 🟡 `optional` | 🟧 `personal` | Windows                 | 手書き               | 手作業適用         | —                                                | 可       | キーマップ入口。適用・復元手順を台帳化し、実機反映は dry-run とバックアップ必須               |
| **Microsoft Store アプリ一覧** | 🟡 `optional` | ⚪ `standard` | Windows                 | 手書き一覧＋ロジック | 手作業実行         | —                                                | 可       | Store 専用・MSIX・購入ライセンス系など Store 向けアプリだけに使う                             |
| **VS Code 拡張導入**           | 🟡 `optional` | ⚪ `standard` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 拡張一覧再生成後に確認                                                                        |
| **Windows 掃除スクリプト**     | 🟡 `optional` | 🟧 `personal` | Windows                 | 手書き               | 手作業実行         | —                                                | 可       | WhatIf と失敗時終了コード統一                                                                 |
| **systemd user unit example**  | 🟡 `optional` | ⚪ `standard` | Linux                   | テンプレート         | 手作業生成         | —                                                | 可       | 参照切れは修正済み。systemd 起動方法とセットで確認                                            |
| **systemd リンク**             | 🟡 `optional` | 🟧 `personal` | Linux                   | 手書き               | 手作業実行         | —                                                | 可       | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **xremap**                     | 🟡 `optional` | 🟧 `personal` | Linux                   | 手書き               | 自動リンク         | —                                                | 可       | systemd 起動方法とセットで確認                                                                |
| **日本語パッケージ**           | 🟡 `optional` | ⚪ `standard` | Ubuntu                  | 手書き               | 手作業実行         | —                                                | 可       | 現行必要性確認                                                                                |
| **Raspberry Pi セットアップ**  | 🟡 `optional` | 🟧 `personal` | Ubuntu Server           | 手書き               | 文書               | —                                                | 可       | 設計のみ。cloud-init と setup.sh は後続 PR。実機反映は未実施                                  |
| **AutoHotkey JIS 入口**        | 🟠 `review`   | 🟧 `personal` | Windows                 | 手書き               | 手作業起動         | —                                                | 可       | 通常入口との使い分け確認                                                                      |
| **VS Code 拡張一覧**           | 🟠 `review`   | ⚪ `standard` | Windows / WSL / Linux   | 生成                 | 手動インストーラー | .local/bin/code-export / code-export で再生成    | 原則不可 | 現行拡張と整合させて再生成するか確認                                                          |
| **nvm 導入**                   | 🟠 `review`   | ⚪ `standard` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認                      |
| **pyenv 導入**                 | 🟠 `review`   | ⚪ `standard` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認                      |
| **rbenv 導入**                 | 🟠 `review`   | ⚪ `standard` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認                      |
| **コード依存導入**             | 🟠 `review`   | 🟧 `personal` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 未固定グローバル導入の要否                                                                    |
| **自作スクリプト導入**         | 🟠 `review`   | 🟧 `personal` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | link.sh との責務確認                                                                          |
| **Arch / yay パッケージ**      | 🔴 `legacy`   | ⚪ `standard` | Arch Linux              | 手書き一覧＋ロジック | 手作業実行         | —                                                | 可       | Arch Linux は現在使っていない。対象ごとに撤去判断                                             |
| **Azure Data Studio**          | 🔴 `legacy`   | ⚪ `standard` | Windows                 | 手書き＋アプリ書換   | 自動リンク         | 手書き＋アプリ書換 / アプリ設定画面または手編集  | 可       | サポート終了。撤去候補                                                                        |
| **Jekyll 導入**                | 🔴 `legacy`   | 🟧 `personal` | Ubuntu                  | 手書き               | 手作業実行         | —                                                | 可       | PPA 前提。現行利用確認                                                                        |
| **Volta 導入**                 | 🔴 `legacy`   | ⚪ `standard` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | unmaintained。移行候補                                                                        |
| **直接ダウンロード**           | 🔴 `legacy`   | 🟧 `personal` | Windows                 | 手書き一覧＋ロジック | 手作業実行         | —                                                | 可       | 例外扱い。HTTP 取得は廃止済み。HTTPS 直接取得を winget / Store へ集約して対象ごとに撤去判断   |
| **Brewfile**                   | 🟣 `future`   | ⚪ `standard` | macOS                   | 生成                 | 手作業実行         | Homebrew Bundle / macOS 追加時に再生成方法を確認 | 要確認   | macOS は現在未対応。将来追加時の材料として残す                                                |

## 個別確認が残る論点

1. VS Code 拡張一覧を現行拡張から再生成するか。
2. AutoHotkey JIS 入口と通常入口の使い分け。
3. コード依存導入、自作スクリプト導入の責務と現行利用。
4. Node / Python / Ruby / Java のうち実際に使う言語と、各言語で採用する標準寄りの管理ツール。
5. 手作業配置の現行利用確認と、manual として明文化するか自動化するか。

## 運用

- 既存対象のファイル追加・修正では、台帳の更新は不要。
- 新しい対象を増やした時、状態・標準度・配置方法・生成元が変わった時だけ更新する。
- 状態を 🔴 `legacy` に変えたら、撤去時期または残す理由を対象別台帳の確認事項へ書く。
