# dotfiles 棚卸し台帳

> 2026-12-22 の決定を反映した台帳。`review` は個別確認が残るもの。

## 👀 まず見る場所

| 状態 | 意味 | ファイル数 |
|---|---|---:|
| 🟢 `active` | 現在の標準構成 | 45 |
| 🔵 `manual` | 現行だが手作業が必要 | 8 |
| 🟡 `optional` | 必要な環境・用途だけ | 11 |
| 🟠 `review` | 個別確認が残る | 7 |
| 🔴 `legacy` | 終了・旧環境・撤去候補 | 5 |
| 🟣 `future` | 将来追加候補 | 1 |

| 標準度 | 意味 | ファイル数 |
|---|---|---:|
| ⚪ `standard` | 標準そのもの | 21 |
| 🟩 `additive` | 標準操作を残して近道を追加 | 10 |
| 🟧 `personal` | 個人の習慣に寄せたもの | 46 |
| 🟥 `lock-in` | ないと作業が止まるもの | 0 |

> [!TIP]
> 普段見る時は、🟠 `review` と 🔴 `legacy` だけ拾えばよい。🟢 `active` は現行構成として維持する。

## ✅ 決定済み方針

- 対象 OS は Windows / WSL を主対象、独立した Ubuntu 環境を `optional`、Arch Linux を `legacy`、macOS を `future` とする。
- 標準から大きく外れた構成はなるべく避け、標準操作を消さずに近道を追加する。
- キーマップ置き換えは Mac 等の Emacs コマンド再現で、入口だけ CapsLock → F13 にする。
- chezmoi 等へ全面移行せず、今の骨格を維持してリンク処理を安全化する。
- PR マージと既存環境への反映は分ける。実機へ影響する反映は dry-run とバックアップを必須とする。
- エージェント向け指示はルートの `AGENTS.md` 1 本を正本とし、レビュー担当は gemini > Copilot とする。
- リポジトリは public を継続し、認証情報、秘密、個人設定の実ファイルは入れない。
- 生成物は生成元、再生成方法、手編集可否を台帳に書く。
- 言語管理ツールは統一せず、言語ごとに標準寄りの道具を使う。使っていない言語は初期化しない。
- Windows アプリ取得は winget リポジトリを優先し、Microsoft Store は Store 向けアプリだけに使う。直接ダウンロードは例外とする。
- legacy は台帳で明示してから、対象ごとに PR を分けて撤去する。
- README は入口とし、詳細は `docs/` へ分ける。
- CI は静的検査、整合性確認、一時 HOME でのリンク確認と冪等性確認までとする。
- ライセンスは付けない。第三者由来のコードや設定断片は表示を個別に確認する。

## 🏷️ 状態の定義

- 🟢 `active`: 現在の標準構成。セットアップで再現すべきもの。
- 🔵 `manual`: 現行だが、手作業インポート・コピー・適用が必要なもの。
- 🟡 `optional`: 必要な環境・用途でのみ使うもの。
- 🟠 `review`: 現行か旧環境か、標準構成に含めるか個別確認が必要なもの。
- 🔴 `legacy`: 終了・旧環境・置換候補。対象ごとに撤去判断する。
- 🟣 `future`: 現在未対応で、将来追加候補として材料を残すもの。

## 📏 標準度の定義

- ⚪ `standard`: 標準そのもの、または標準値を明示したもの。
- 🟩 `additive`: 標準操作を残したまま近道を追加したもの。
- 🟧 `personal`: 個人の習慣に寄せたもの。環境が変わると効率が落ちる。
- 🟥 `lock-in`: その設定・機器・道具がないと作業が止まるもの。

## 📋 対象別台帳

状態の順に並べている。🟢 現行、🔵 手作業、🟡 任意、🟠 要確認、🔴 撤去候補、🟣 将来候補。

| 対象 | 状態 | 標準度 | OS | 種別 | 配置方法 | 生成元・再生成 | 手編集 | ファイル数 | 最終 Git 更新 | 確認事項 |
|---|---|---|---|---|---|---|---|---:|---|---|
| **AutoHotkey** | 🟢 `active` | 🟧 `personal` | Windows | 手書き | 入口を自動リンク | — | 可 | 7 | 2026-10-12 | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| **Git 個人設定 example** | 🟢 `active` | ⚪ `standard` | Windows / WSL / Linux | テンプレート | 生成して自動リンク | — | 可 | 1 | 2024-03-07 | 実ファイルの置き場統一 |
| **Git 属性** | 🟢 `active` | ⚪ `standard` | 全環境 | 手書き | Git | — | 可 | 1 | 2024-07-26 | 改行方針確認 |
| **Git 設定** | 🟢 `active` | 🟩 `additive` | Windows / WSL / Linux | 手書き | 自動リンク | — | 可 | 2 | 2026-07-21 | credential helper の OS 差確認 |
| **GitHub Actions CI** | 🟢 `active` | ⚪ `standard` | GitHub | 手書き | 自動実行 | — | 可 | 1 | 2025-02-02 | 静的検査・整合性確認・一時 HOME のリンク確認へ修正予定 |
| **Linux セットアップ入口** | 🟢 `active` | 🟧 `personal` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2025-05-27 | 情報漏えいと OS 更新分離 |
| **Linux リンク** | 🟢 `active` | 🟧 `personal` | WSL / Linux | 手書き | setup から実行 | — | 可 | 1 | 2024-03-15 | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **Linux 基本パッケージ** | 🟢 `active` | ⚪ `standard` | WSL / Linux | 手書き一覧＋ロジック | setup から実行 | — | 可 | 1 | 2026-09-03 | 一覧分離と PPA 確認 |
| **PowerShell profile** | 🟢 `active` | 🟩 `additive` | Windows | 手書き | 自動リンク | — | 可 | 1 | 2024-07-26 | Windows PowerShell / PowerShell 7 の対象確認 |
| **README** | 🟢 `active` | ⚪ `standard` | 全環境 | 手書き | 文書 | — | 可 | 1 | 2025-02-02 | 入口化し、詳細は docs/ へ分ける予定 |
| **Sheldon** | 🟢 `active` | 🟧 `personal` | WSL / Linux / macOS | 手書き | 自動リンク | — | 可 | 1 | 2024-08-17 | プラグイン棚卸し |
| **Sheldon 導入** | 🟢 `active` | 🟧 `personal` | WSL / Linux | 手書き | setup から実行 | — | 可 | 1 | 2024-03-11 | バージョン固定・検証 |
| **VS Code 設定** | 🟢 `active` | 🟩 `additive` | Windows / WSL / Linux | 手書き＋アプリ書換 | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 3 | 2026-09-03 | 拡張一覧との整合確認 |
| **Windows Terminal** | 🟢 `active` | 🟩 `additive` | Windows | 手書き＋アプリ書換 | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 1 | 2026-01-06 | GUID・旧プロファイル確認 |
| **Windows リンク** | 🟢 `active` | 🟧 `personal` | Windows | 手書き | 手作業実行 | — | 可 | 1 | 2026-01-14 | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **winget アプリ一覧** | 🟢 `active` | ⚪ `standard` | Windows | 手書き一覧＋ロジック | 手作業実行 | — | 可 | 1 | 2026-12-14 | Windows アプリ取得の優先経路。終了済みアプリと結果集計を確認 |
| **zsh 個人設定 example** | 🟢 `active` | 🟧 `personal` | WSL / Linux / macOS | テンプレート | 手作業生成 | — | 可 | 1 | 2025-05-27 | 生成手順を自動化するか決定 |
| **zsh 環境入口** | 🟢 `active` | 🟩 `additive` | WSL / Linux / macOS | 手書き | 自動リンク | — | 可 | 1 | 2024-03-08 | XDG 方針維持 |
| **zsh 設定** | 🟢 `active` | 🟧 `personal` | WSL / Linux / macOS | 手書き | 自動リンク | — | 可 | 5 | 2026-07-21 | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| **エージェント向け指示** | 🟢 `active` | ⚪ `standard` | 全環境 | 手書き | 文書 | — | 可 | 1 | 2026-12-22 | エージェント向け指示の正本。内容を他ファイルへ複製しない |
| **セットアップ見出し** | 🟢 `active` | 🟧 `personal` | WSL / Linux | 手書き | 内部利用 | — | 可 | 1 | 2024-03-11 | 非 TTY 対応は低優先 |
| **ホワイトリスト** | 🟢 `active` | 🟩 `additive` | 全環境 | 手書き | Git | — | 可 | 1 | 2026-12-07 | 整合性検査追加 |
| **棚卸し台帳** | 🟢 `active` | ⚪ `standard` | 全環境 | 手書き | 文書 | — | 可 | 1 | 2026-12-22 | 状態・標準度・生成元・最終確認日の正本 |
| **自作コマンド** | 🟢 `active` | 🟧 `personal` | WSL / Linux | 手書き | 自動リンク | — | 可 | 9 | 2025-02-02 | 各コマンドの現行利用確認 |
| **Crossnote** | 🔵 `manual` | 🟧 `personal` | Windows / Linux | 手書き | 手作業配置 | — | 可 | 1 | 2024-04-18 | 現行利用確認 |
| **Stylus** | 🔵 `manual` | 🟧 `personal` | ブラウザ | 手書き | 手作業インポート | — | 可 | 2 | 2026-01-08 | 対象サイトの現行確認 |
| **VIA キーマップ** | 🔵 `manual` | 🟧 `personal` | Windows / macOS / Linux | エクスポート | 手作業インポート | VIA / VIA から再エクスポート | 原則不可 | 2 | 2026-11-20 | 現行キーボードか確認 |
| **WSL 設定** | 🔵 `manual` | ⚪ `standard` | Windows | 手書き | 手作業コピー | — | 可 | 1 | 2025-05-01 | mirrored networking の理由を記録 |
| **WinMerge** | 🔵 `manual` | 🟩 `additive` | Windows | 手書き | 手作業配置 | — | 可 | 1 | 2024-04-13 | 現行利用確認 |
| **YouTube / OBS CSS** | 🔵 `manual` | 🟧 `personal` | Windows / ブラウザ | 手書き | 手作業配置 | — | 可 | 1 | 2026-01-08 | 現行利用確認 |
| **CapsLock→F13 レジストリ** | 🟡 `optional` | 🟧 `personal` | Windows | 手書き | 手作業適用 | — | 可 | 2 | 2024-03-16 | キーマップ入口。適用・復元手順を台帳化し、実機反映は dry-run とバックアップ必須 |
| **Microsoft Store アプリ一覧** | 🟡 `optional` | ⚪ `standard` | Windows | 手書き一覧＋ロジック | 手作業実行 | — | 可 | 1 | 2024-08-13 | Store 専用・MSIX・購入ライセンス系など Store 向けアプリだけに使う |
| **VS Code 拡張導入** | 🟡 `optional` | ⚪ `standard` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-03-11 | 拡張一覧再生成後に確認 |
| **Windows 掃除スクリプト** | 🟡 `optional` | 🟧 `personal` | Windows | 手書き | 手作業実行 | — | 可 | 3 | 2026-12-07 | WhatIf と失敗時終了コード統一 |
| **systemd user unit example** | 🟡 `optional` | ⚪ `standard` | Linux | テンプレート | 手作業生成 | — | 可 | 1 | 2024-03-15 | 参照切れ修正が必要 |
| **systemd リンク** | 🟡 `optional` | 🟧 `personal` | Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-03-15 | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| **xremap** | 🟡 `optional` | 🟧 `personal` | Linux | 手書き | 自動リンク | — | 可 | 1 | 2024-03-15 | systemd 起動方法とセットで確認 |
| **日本語パッケージ** | 🟡 `optional` | ⚪ `standard` | Ubuntu | 手書き | 手作業実行 | — | 可 | 1 | 2024-03-11 | 現行必要性確認 |
| **AutoHotkey JIS 入口** | 🟠 `review` | 🟧 `personal` | Windows | 手書き | 手作業起動 | — | 可 | 1 | 2025-01-27 | 通常入口との使い分け確認 |
| **VS Code 拡張一覧** | 🟠 `review` | ⚪ `standard` | Windows / WSL / Linux | 生成 | 手動インストーラー | .local/bin/code-export / code-export で再生成 | 原則不可 | 1 | 2024-11-25 | 現行拡張と整合させて再生成するか確認 |
| **nvm 導入** | 🟠 `review` | ⚪ `standard` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-04-02 | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| **pyenv 導入** | 🟠 `review` | ⚪ `standard` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-04-02 | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| **rbenv 導入** | 🟠 `review` | ⚪ `standard` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-04-02 | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| **コード依存導入** | 🟠 `review` | 🟧 `personal` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-05-13 | 未固定グローバル導入の要否 |
| **自作スクリプト導入** | 🟠 `review` | 🟧 `personal` | WSL / Linux | 手書き | setup から実行 | — | 可 | 1 | 2024-04-20 | link.sh との責務確認 |
| **Arch / yay パッケージ** | 🔴 `legacy` | ⚪ `standard` | Arch Linux | 手書き一覧＋ロジック | 手作業実行 | — | 可 | 1 | 2024-03-14 | Arch Linux は現在使っていない。対象ごとに撤去判断 |
| **Azure Data Studio** | 🔴 `legacy` | ⚪ `standard` | Windows | 手書き＋アプリ書換 | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 1 | 2024-03-07 | サポート終了。撤去候補 |
| **Jekyll 導入** | 🔴 `legacy` | 🟧 `personal` | Ubuntu | 手書き | 手作業実行 | — | 可 | 1 | 2024-03-11 | PPA 前提。現行利用確認 |
| **Volta 導入** | 🔴 `legacy` | ⚪ `standard` | WSL / Linux | 手書き | 手作業実行 | — | 可 | 1 | 2024-04-05 | unmaintained。移行候補 |
| **直接ダウンロード** | 🔴 `legacy` | 🟧 `personal` | Windows | 手書き一覧＋ロジック | 手作業実行 | — | 可 | 1 | 2025-01-27 | 例外扱い。HTTP 取得は廃止し、winget / Store へ集約して対象ごとに撤去判断 |
| **Brewfile** | 🟣 `future` | ⚪ `standard` | macOS | 生成 | 手作業実行 | Homebrew Bundle / macOS 追加時に再生成方法を確認 | 要確認 | 1 | 2024-03-15 | macOS は現在未対応。将来追加時の材料として残す |

## ❓ 個別確認が残る論点

1. VS Code 拡張一覧を現行拡張から再生成するか。
2. AutoHotkey JIS 入口と通常入口の使い分け。
3. コード依存導入、自作スクリプト導入の責務と現行利用。
4. Node / Python / Ruby / Java のうち実際に使う言語と、各言語で採用する標準寄りの管理ツール。
5. 手作業配置の現行利用確認と、manual として明文化するか自動化するか。

## 🗂️ ファイル別一覧

パス順。状態と標準度は色で拾えるようにしている。

| ファイル | 対象 | 状態 | 標準度 | 配置方法 | 生成元・再生成 | 手編集 | 最終 Git 更新 | 最終確認日 | 備考 |
|---|---|---|---|---|---|---|---|---|---|
| `.config/autohotkey/kems-ahk-jis.ahk` | AutoHotkey JIS 入口 | 🟠 `review` | 🟧 `personal` | 手作業起動 | — | 可 | 2025-01-27 |  | 通常入口との使い分け確認 |
| `.config/autohotkey/kems-ahk.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2025-01-07 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/libs/IMEv2.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2024-04-18 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/libs/SendKey.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2025-01-07 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/modules/alt-ime.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2025-01-07 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/modules/app.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2025-01-07 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/modules/common.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2026-10-12 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/autohotkey/modules/jis.ahk` | AutoHotkey | 🟢 `active` | 🟧 `personal` | 入口を自動リンク | — | 可 | 2026-08-17 |  | コマンド意味は Mac 等の Emacs 再現で additive、入口は personal |
| `.config/azuredatastudio/User/settings.json` | Azure Data Studio | 🔴 `legacy` | ⚪ `standard` | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 2024-03-07 |  | サポート終了。撤去候補 |
| `.config/brewfile/Brewfile` | Brewfile | 🟣 `future` | ⚪ `standard` | 手作業実行 | Homebrew Bundle / macOS 追加時に再生成方法を確認 | 要確認 | 2024-03-15 |  | macOS は現在未対応。将来追加時の材料として残す |
| `.config/Code/extensions` | VS Code 拡張一覧 | 🟠 `review` | ⚪ `standard` | 手動インストーラー | .local/bin/code-export / code-export で再生成 | 原則不可 | 2024-11-25 |  | 現行拡張と整合させて再生成するか確認 |
| `.config/Code/User/keybindings.json` | VS Code 設定 | 🟢 `active` | 🟩 `additive` | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 2024-12-30 |  | 拡張一覧との整合確認 |
| `.config/Code/User/settings.json` | VS Code 設定 | 🟢 `active` | 🟩 `additive` | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 2026-09-03 |  | 拡張一覧との整合確認 |
| `.config/Code/User/snippets/markdown.json` | VS Code 設定 | 🟢 `active` | 🟩 `additive` | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 2024-04-17 |  | 拡張一覧との整合確認 |
| `.config/crossnote/style.less` | Crossnote | 🔵 `manual` | 🟧 `personal` | 手作業配置 | — | 可 | 2024-04-18 |  | 現行利用確認 |
| `.config/git/config` | Git 設定 | 🟢 `active` | 🟩 `additive` | 自動リンク | — | 可 | 2024-07-26 |  | credential helper の OS 差確認 |
| `.config/git/ignore` | Git 設定 | 🟢 `active` | 🟩 `additive` | 自動リンク | — | 可 | 2026-07-21 |  | credential helper の OS 差確認 |
| `.config/git/local.example` | Git 個人設定 example | 🟢 `active` | ⚪ `standard` | 生成して自動リンク | — | 可 | 2024-03-07 |  | 実ファイルの置き場統一 |
| `.config/Microsoft.WindowsTerminal/LocalState/settings.json` | Windows Terminal | 🟢 `active` | 🟩 `additive` | 自動リンク | 手書き＋アプリ書換 / アプリ設定画面または手編集 | 可 | 2026-01-06 |  | GUID・旧プロファイル確認 |
| `.config/sheldon/plugins.toml` | Sheldon | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-08-17 |  | プラグイン棚卸し |
| `.config/systemd/user/xremap.service.example` | systemd user unit example | 🟡 `optional` | ⚪ `standard` | 手作業生成 | — | 可 | 2024-03-15 |  | 参照切れ修正が必要 |
| `.config/VIA/Keymap-K7 Max RGB-20-19-45.json` | VIA キーマップ | 🔵 `manual` | 🟧 `personal` | 手作業インポート | VIA / VIA から再エクスポート | 原則不可 | 2026-11-20 |  | 現行キーボードか確認 |
| `.config/VIA/nuphy_air60_v2.layout.json` | VIA キーマップ | 🔵 `manual` | 🟧 `personal` | 手作業インポート | VIA / VIA から再エクスポート | 原則不可 | 2024-08-05 |  | 現行キーボードか確認 |
| `.config/web/stylus/discord.com.css` | Stylus | 🔵 `manual` | 🟧 `personal` | 手作業インポート | — | 可 | 2026-01-08 |  | 対象サイトの現行確認 |
| `.config/web/stylus/universal.css` | Stylus | 🔵 `manual` | 🟧 `personal` | 手作業インポート | — | 可 | 2026-01-08 |  | 対象サイトの現行確認 |
| `.config/web/youtube/live/css4obs.txt` | YouTube / OBS CSS | 🔵 `manual` | 🟧 `personal` | 手作業配置 | — | 可 | 2026-01-08 |  | 現行利用確認 |
| `.config/WindowsPowerShell/Microsoft.PowerShell_profile.ps1` | PowerShell profile | 🟢 `active` | 🟩 `additive` | 自動リンク | — | 可 | 2024-07-26 |  | Windows PowerShell / PowerShell 7 の対象確認 |
| `.config/WinMerge/wmignore.flt` | WinMerge | 🔵 `manual` | 🟩 `additive` | 手作業配置 | — | 可 | 2024-04-13 |  | 現行利用確認 |
| `.config/WSL/.wslconfig` | WSL 設定 | 🔵 `manual` | ⚪ `standard` | 手作業コピー | — | 可 | 2025-05-01 |  | mirrored networking の理由を記録 |
| `.config/xremap/config.yml` | xremap | 🟡 `optional` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-15 |  | systemd 起動方法とセットで確認 |
| `.config/zsh/.zshrc` | zsh 設定 | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-08 |  | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| `.config/zsh/alias.zsh` | zsh 設定 | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2026-07-21 |  | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| `.config/zsh/env.zsh` | zsh 設定 | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2025-04-15 |  | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| `.config/zsh/local.zsh.example` | zsh 個人設定 example | 🟢 `active` | 🟧 `personal` | 手作業生成 | — | 可 | 2025-05-27 |  | 生成手順を自動化するか決定 |
| `.config/zsh/option.sync.zsh` | zsh 設定 | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-08-17 |  | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| `.config/zsh/theme.sync.zsh` | zsh 設定 | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-08-17 |  | 使っていない言語管理ツールの初期化を外す。alias / abbr の標準度を個別確認 |
| `.gitattributes` | Git 属性 | 🟢 `active` | ⚪ `standard` | Git | — | 可 | 2024-07-26 |  | 改行方針確認 |
| `.github/workflows/ci.yml` | GitHub Actions CI | 🟢 `active` | ⚪ `standard` | 自動実行 | — | 可 | 2025-02-02 |  | 静的検査・整合性確認・一時 HOME のリンク確認へ修正予定 |
| `.gitignore` | ホワイトリスト | 🟢 `active` | 🟩 `additive` | Git | — | 可 | 2026-12-07 |  | 整合性検査追加 |
| `.local/bin/acd` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2025-02-02 |  | 各コマンドの現行利用確認 |
| `.local/bin/cj` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-08 |  | 各コマンドの現行利用確認 |
| `.local/bin/code-export` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-10 |  | 各コマンドの現行利用確認 |
| `.local/bin/docker-clean` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-06-13 |  | 各コマンドの現行利用確認 |
| `.local/bin/docker-ls-all` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-06-13 |  | 各コマンドの現行利用確認 |
| `.local/bin/fd` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-09-30 |  | 各コマンドの現行利用確認 |
| `.local/bin/ffmpeg-all` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-08 |  | 各コマンドの現行利用確認 |
| `.local/bin/hr` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-11 |  | 各コマンドの現行利用確認 |
| `.local/bin/moda` | 自作コマンド | 🟢 `active` | 🟧 `personal` | 自動リンク | — | 可 | 2024-03-08 |  | 各コマンドの現行利用確認 |
| `.zshenv` | zsh 環境入口 | 🟢 `active` | 🟩 `additive` | 自動リンク | — | 可 | 2024-03-08 |  | XDG 方針維持 |
| `AGENTS.md` | エージェント向け指示 | 🟢 `active` | ⚪ `standard` | 文書 | — | 可 | 2026-12-22 |  | エージェント向け指示の正本。内容を他ファイルへ複製しない |
| `docs/inventory.md` | 棚卸し台帳 | 🟢 `active` | ⚪ `standard` | 文書 | — | 可 | 2026-12-22 |  | 状態・標準度・生成元・最終確認日の正本 |
| `README.md` | README | 🟢 `active` | ⚪ `standard` | 文書 | — | 可 | 2025-02-02 |  | 入口化し、詳細は docs/ へ分ける予定 |
| `scripts/pwsh/clean-browser-cache.ps1` | Windows 掃除スクリプト | 🟡 `optional` | 🟧 `personal` | 手作業実行 | — | 可 | 2026-12-07 |  | WhatIf と失敗時終了コード統一 |
| `scripts/pwsh/clean-shader-cache.ps1` | Windows 掃除スクリプト | 🟡 `optional` | 🟧 `personal` | 手作業実行 | — | 可 | 2026-12-07 |  | WhatIf と失敗時終了コード統一 |
| `scripts/pwsh/clean-temp.ps1` | Windows 掃除スクリプト | 🟡 `optional` | 🟧 `personal` | 手作業実行 | — | 可 | 2026-12-07 |  | WhatIf と失敗時終了コード統一 |
| `setup/linux/header.sh` | セットアップ見出し | 🟢 `active` | 🟧 `personal` | 内部利用 | — | 可 | 2024-03-11 |  | 非 TTY 対応は低優先 |
| `setup/linux/install-code-dependency.sh` | コード依存導入 | 🟠 `review` | 🟧 `personal` | 手作業実行 | — | 可 | 2024-05-13 |  | 未固定グローバル導入の要否 |
| `setup/linux/install-jekyll.sh` | Jekyll 導入 | 🔴 `legacy` | 🟧 `personal` | 手作業実行 | — | 可 | 2024-03-11 |  | PPA 前提。現行利用確認 |
| `setup/linux/install-language-pack-ja.sh` | 日本語パッケージ | 🟡 `optional` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-03-11 |  | 現行必要性確認 |
| `setup/linux/install-nvm.sh` | nvm 導入 | 🟠 `review` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-04-02 |  | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| `setup/linux/install-packages-from-yay.sh` | Arch / yay パッケージ | 🔴 `legacy` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-03-14 |  | Arch Linux は現在使っていない。対象ごとに撤去判断 |
| `setup/linux/install-packages.sh` | Linux 基本パッケージ | 🟢 `active` | ⚪ `standard` | setup から実行 | — | 可 | 2026-09-03 |  | 一覧分離と PPA 確認 |
| `setup/linux/install-pyenv.sh` | pyenv 導入 | 🟠 `review` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-04-02 |  | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| `setup/linux/install-rbenv.sh` | rbenv 導入 | 🟠 `review` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-04-02 |  | 言語ごとに標準寄りの道具を使う方針。実際に使う言語と採用ツールを個別確認 |
| `setup/linux/install-scripts.sh` | 自作スクリプト導入 | 🟠 `review` | 🟧 `personal` | setup から実行 | — | 可 | 2024-04-20 |  | link.sh との責務確認 |
| `setup/linux/install-sheldon.sh` | Sheldon 導入 | 🟢 `active` | 🟧 `personal` | setup から実行 | — | 可 | 2024-03-11 |  | バージョン固定・検証 |
| `setup/linux/install-volta.sh` | Volta 導入 | 🔴 `legacy` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-04-05 |  | unmaintained。移行候補 |
| `setup/linux/install-vscode-extensions.sh` | VS Code 拡張導入 | 🟡 `optional` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-03-11 |  | 拡張一覧再生成後に確認 |
| `setup/linux/link-systemd.sh` | systemd リンク | 🟡 `optional` | 🟧 `personal` | 手作業実行 | — | 可 | 2024-03-15 |  | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| `setup/linux/link.sh` | Linux リンク | 🟢 `active` | 🟧 `personal` | setup から実行 | — | 可 | 2024-03-15 |  | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |
| `setup/linux/setup.sh` | Linux セットアップ入口 | 🟢 `active` | 🟧 `personal` | 手作業実行 | — | 可 | 2025-05-27 |  | 情報漏えいと OS 更新分離 |
| `setup/windows/capslock-to-f13-revert.reg` | CapsLock→F13 レジストリ | 🟡 `optional` | 🟧 `personal` | 手作業適用 | — | 可 | 2024-03-16 |  | キーマップ入口。適用・復元手順を台帳化し、実機反映は dry-run とバックアップ必須 |
| `setup/windows/capslock-to-f13.reg` | CapsLock→F13 レジストリ | 🟡 `optional` | 🟧 `personal` | 手作業適用 | — | 可 | 2024-03-16 |  | キーマップ入口。適用・復元手順を台帳化し、実機反映は dry-run とバックアップ必須 |
| `setup/windows/get-apps.ps1` | 直接ダウンロード | 🔴 `legacy` | 🟧 `personal` | 手作業実行 | — | 可 | 2025-01-27 |  | 例外扱い。HTTP 取得は廃止し、winget / Store へ集約して対象ごとに撤去判断 |
| `setup/windows/install-apps-from-msstore.ps1` | Microsoft Store アプリ一覧 | 🟡 `optional` | ⚪ `standard` | 手作業実行 | — | 可 | 2024-08-13 |  | Store 専用・MSIX・購入ライセンス系など Store 向けアプリだけに使う |
| `setup/windows/install-apps-from-winget.ps1` | winget アプリ一覧 | 🟢 `active` | ⚪ `standard` | 手作業実行 | — | 可 | 2026-12-14 |  | Windows アプリ取得の優先経路。終了済みアプリと結果集計を確認 |
| `setup/windows/link.ps1` | Windows リンク | 🟢 `active` | 🟧 `personal` | 手作業実行 | — | 可 | 2026-01-14 |  | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化 |

## 🔁 運用

- 新規ファイル追加時は、台帳、`.gitignore`、リンク処理、README / docs の要否を同時に確認する。
- 実機で確認したら「最終確認日」を更新する。Git 更新日とは分ける。
- 状態を 🔴 `legacy` に変えたら、撤去時期または残す理由を備考へ書く。
- 生成物には生成元、再生成方法、手編集可否を書く。
- PR は目的とリスクの纏まりごとに分け、既存環境への影響・反映方法・確認方法・戻し方を書く。
