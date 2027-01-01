# dotfiles 棚卸し台帳

対象ごとの状態と配置方法だけを置く。作業方針は [`AGENTS.md`](../AGENTS.md) を正本とし、ファイル一覧は持たない (必要なら `git ls-files` で見る)。

普段見る時は `manual` と `optional` だけ拾えばよい。セットアップで自動再現されないものがそこにある。

## 🟢 `active` (31 件)

現在の標準構成。セットアップで再現すべきもの。

| 対象 | OS | 配置方法 | 確認事項 |
| --- | --- | --- | --- |
| **AutoHotkey** | Windows | 入口を自動リンク | コマンド意味は Mac 等の Emacs 再現 |
| **AutoHotkey JIS 入口** | Windows | 手作業起動 | ノート PC は JIS 入口、メイン PC は US 外付けキーボードで通常入口 |
| **Git 個人設定 example** | Windows / WSL / Linux | 生成して自動リンク | 無ければコピーだけ自動、値の入力は手作業 |
| **Git 属性** | 全環境 | Git | LF 統一、bat / cmd / ps1 は CRLF |
| **Git 設定** | Windows / WSL / Linux | 自動リンク | credential helper は OS ごとに個人設定へ書く |
| **GitHub Actions CI** | GitHub | 自動実行 | 静的検査・整合性確認・一時 HOME のリンク確認と冪等性確認まで |
| **Linux セットアップ入口** | WSL / Linux | 手作業実行 | OS 更新とは分離する |
| **Linux リンク** | WSL / Linux | setup から実行 | chezmoi へ移行せず現行骨格を維持。dry-run とバックアップあり |
| **Linux 基本パッケージ** | WSL / Linux | setup から実行 | Git は標準リポジトリ (PPA なし) |
| **PowerShell profile** | Windows | 自動リンク | Windows PowerShell 5.1 のみ対象。PowerShell 7 は入れる時に共用する |
| **README** | 全環境 | 文書 | 入口と詳細を 1 枚で持つ。docs/ へ分けない |
| **Sheldon** | WSL / Linux / macOS | 自動リンク | プラグイン 5 件 |
| **Sheldon 導入** | WSL / Linux | setup から実行 | 0.8.6 に固定し導入後に検証する。更新は版数を書き換える |
| **fnm 導入** | WSL / Linux | setup から実行 | Node は fnm、npm は Node 同梱。導入済みなら入れ直さない |
| **uv 導入** | WSL / Linux | setup から実行 | Python は uv で版と仮想環境を扱う。導入済みなら入れ直さない |
| **VS Code 設定** | Windows / WSL / Linux | 自動リンク | アプリ設定画面または手編集。Copilot は無効化設定のみで拡張一覧に無いのが正しい |
| **Windows Terminal** | Windows | 自動リンク | アプリ設定画面または手編集 |
| **Windows リンク** | Windows | setup から実行 | chezmoi へ移行せず現行骨格を維持。dry-run とバックアップあり |
| **Windows セットアップ入口** | Windows | 手作業実行 | アプリ導入、リンク作成、VS Code 拡張導入を順に実行する。直接ダウンロードと CapsLock は手作業 |
| **winget アプリ一覧** | Windows | setup から実行 | Windows アプリ取得の優先経路 |
| **zsh 個人設定 example** | WSL / Linux / macOS | 手作業生成 | 無ければコピーだけ自動、値の入力は手作業 |
| **zsh 環境入口** | WSL / Linux / macOS | 自動リンク | XDG 方針 |
| **zsh 設定** | WSL / Linux / macOS | 自動リンク | macOS 分岐は無い。使う時に組み直す |
| **エージェント向け指示** | 全環境 | 文書 | 内容を他ファイルへ複製しない |
| **セットアップ見出し** | WSL / Linux | 内部利用 | 非 TTY でも 80 桁で表示する |
| **ホワイトリスト** | 全環境 | Git | 整合性検査あり |
| **棚卸し台帳** | 全環境 | 文書 | この文書。ファイル一覧は持たない |
| **自作コマンド** | WSL / Linux | 自動リンク | 全 9 件。ew を正とし旧名 fd は考えない |
| **VS Code 拡張一覧** | Windows / WSL / Linux | 手動インストーラー | 生成物。`bin/code-export` で再生成する。手編集しない |
| **Microsoft Store アプリ一覧** | Windows | setup から実行 | 6 件。Store 専用・MSIX・購入ライセンス系だけに使う |
| **VS Code 拡張導入** | Windows / WSL / Linux | setup から実行 | 導入済みは飛ばす |

## 🔵 `manual` (6 件)

現行だが、手作業インポート・コピー・適用が必要なもの。

| 対象 | OS | 配置方法 | 確認事項 |
| --- | --- | --- | --- |
| **Stylus** | ブラウザ | 手作業インポート | 3 件 (discord.com、twitch.tv、universal) |
| **VIA キーマップ** | Windows / macOS / Linux | 手作業インポート | VIA から再エクスポートする。Keychron K7 Max RGB のみ。手編集しない |
| **WinMerge** | Windows | 手作業配置 | — |
| **YouTube / OBS CSS** | Windows / ブラウザ | 手作業配置 | — |
| **直接ダウンロード** | Windows | 手作業実行 | winget / Store に無いものだけ (ChangeKey、すじこ、HackGen、Noto Sans JP) |
| **CapsLock→F13 レジストリ** | Windows | 手作業適用 | AutoHotkey の入口。適用・復元手順は README。実機反映は事前確認とバックアップ必須 |

## 🟡 `optional` (5 件)

必要な環境・用途でのみ使うもの。

| 対象 | OS | 配置方法 | 確認事項 |
| --- | --- | --- | --- |
| **Windows 掃除スクリプト** | Windows | 手作業実行 | WhatIf あり |
| **systemd user unit example** | Linux | 手作業生成 | 独立 Ubuntu 用。xremap の起動方法とセット |
| **systemd リンク** | Linux | 手作業実行 | dry-run とバックアップあり |
| **xremap** | Linux | 自動リンク | 独立 Ubuntu 用で、WSL ではリンクしない |
| **日本語パッケージ** | Ubuntu | 手作業実行 | OS 更新とは分離する |

## 🟣 `future` (1 件)

現在未対応で、将来追加候補として材料を残すもの。

| 対象 | OS | 配置方法 | 確認事項 |
| --- | --- | --- | --- |
| **Brewfile** | macOS | 手作業実行 | macOS は現在未対応。将来追加時の材料として残す |

## 運用

- 既存対象のファイル追加・修正では、台帳の更新は不要。
- 新しい対象を増やした時、状態・配置方法・確認事項が変わった時だけ更新する。
- 状態が変わったら、該当するセクションへ行を移す。
