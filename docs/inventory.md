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
| **AutoHotkey JIS 入口**        | 🟢 `active`   | 🟧 `personal` | Windows                 | 手書き               | 手作業起動         | —                                                | 可       | ノート PC は JIS 入口、メイン PC は US 外付けキーボードで AutoHotkey (通常入口)                                                                      |
| **Git 個人設定 example**       | 🟢 `active`   | ⚪ `standard` | Windows / WSL / Linux   | テンプレート         | 生成して自動リンク | —                                                | 可       | 無ければコピーだけ自動、値の入力は手作業へ統一済み (2027-01-01) |
| **Git 属性**                   | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | Git                | —                                                | 可       | 改行方針確認済み。LF 統一、bat / cmd / ps1 は CRLF |
| **Git 設定**                   | 🟢 `active`   | 🟩 `additive` | Windows / WSL / Linux   | 手書き               | 自動リンク         | —                                                | 可       | credential helper は共通設定から外し、OS ごとに個人設定へ書く形にした (2027-01-01) |
| **GitHub Actions CI**          | 🟢 `active`   | ⚪ `standard` | GitHub                  | 手書き               | 自動実行           | —                                                | 可       | 静的検査・整合性確認・一時 HOME のリンク確認と冪等性確認まで実施するようにした    |
| **Linux セットアップ入口**     | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 手作業実行         | —                                                | 可       | 情報漏えい対策、OS 更新分離、Arch の pacman 痕跡の撤去は実施済み |
| **Linux リンク**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化済み |
| **Linux 基本パッケージ**       | 🟢 `active`   | ⚪ `standard` | WSL / Linux             | 手書き一覧＋ロジック | setup から実行     | —                                                | 可       | Git の PPA は撤去し標準リポジトリにした。Arch の pacman / yay 痕跡も撤去済み (2027-01-01) |
| **PowerShell profile**         | 🟢 `active`   | 🟩 `additive` | Windows                 | 手書き               | 自動リンク         | —                                                | 可       | Windows PowerShell 5.1 のみ対象 (2027-01-01 決定)。PowerShell 7 は入れる時に共用する |
| **README**                     | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | 入口と詳細を 1 枚で持つ。docs/ へ分けない (2027-01-01 決定) |
| **Sheldon**                    | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | 2027-01-01 にプラグイン 5 件現行確認済み |
| **Sheldon 導入**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | 0.8.6 に固定し導入後に検証するようにした。更新は意図して版数を書き換える                                                                          |
| **fnm 導入**                   | 🟢 `active`   | ⚪ `standard` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | Node は fnm、npm は Node 同梱。実機移行済み (2027-01-01 確認)。setup.sh へ組み込み済みで、導入済みなら入れ直さない                                                                             |
| **uv 導入**                    | 🟢 `active`   | ⚪ `standard` | WSL / Linux             | 手書き               | setup から実行     | —                                                | 可       | Python は uv で版と仮想環境を扱う。実機移行済み (2027-01-01 確認)。setup.sh へ組み込み済みで、導入済みなら入れ直さない                                                                             |
| **VS Code 設定**               | 🟢 `active`   | 🟩 `additive` | Windows / WSL / Linux   | 手書き＋アプリ書換   | 自動リンク         | 手書き＋アプリ書換 / アプリ設定画面または手編集  | 可       | 拡張一覧との整合確認済み (2027-01-01)。Copilot は無効化設定のみで拡張一覧に無いのが正しい                                                                          |
| **Windows Terminal**           | 🟢 `active`   | 🟩 `additive` | Windows                 | 手書き＋アプリ書換   | 自動リンク         | 手書き＋アプリ書換 / アプリ設定画面または手編集  | 可       | Arch プロファイルは撤去済み (2027-01-01) |
| **Windows リンク**             | 🟢 `active`   | 🟧 `personal` | Windows                 | 手書き               | setup から実行     | —                                                | 可       | chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化済み |
| **Windows セットアップ入口**   | 🟢 `active`   | 🟧 `personal` | Windows                 | 手書き               | 手作業実行         | —                                                | 可       | アプリ導入、リンク作成、VS Code 拡張導入を順に実行する。直接ダウンロードと CapsLock は手作業 (2027-01-01) |
| **winget アプリ一覧**          | 🟢 `active`   | ⚪ `standard` | Windows                 | 手書き一覧＋ロジック | setup から実行     | —                                                | 可       | Windows アプリ取得の優先経路。Windows 側の PowerShell から実行する                                  |
| **zsh 個人設定 example**       | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | テンプレート         | 手作業生成         | —                                                | 可       | 無ければコピーだけ自動、値の入力は手作業へ統一済み (2027-01-01) |
| **zsh 環境入口**               | 🟢 `active`   | 🟩 `additive` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | XDG 方針維持                                                                                  |
| **zsh 設定**                   | 🟢 `active`   | 🟧 `personal` | WSL / Linux / macOS     | 手書き               | 自動リンク         | —                                                | 可       | 古い初期化と alias は整理済み (gcloud、macOS 分岐、venv、Laravel Sail を撤去。macOS は使う時に組み直す) |
| **エージェント向け指示**       | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | エージェント向け指示の正本。内容を他ファイルへ複製しない                                      |
| **セットアップ見出し**         | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 内部利用           | —                                                | 可       | 非 TTY でも 80 桁で表示する形にした (2027-01-01)                                                                           |
| **ホワイトリスト**             | 🟢 `active`   | 🟩 `additive` | 全環境                  | 手書き               | Git                | —                                                | 可       | 整合性検査を追加済み                                                                          |
| **棚卸し台帳**                 | 🟢 `active`   | ⚪ `standard` | 全環境                  | 手書き               | 文書               | —                                                | 可       | 状態・標準度・生成元の正本。ファイル一覧は持たない                                            |
| **自作コマンド**               | 🟢 `active`   | 🟧 `personal` | WSL / Linux             | 手書き               | 自動リンク         | —                                                | 可       | 2027-01-01 に全 9 件現行確認済み。ew を正とし旧名 fd は考えない |
| **VS Code 拡張一覧**           | 🟢 `active`   | ⚪ `standard` | Windows / WSL / Linux   | 生成                 | 手動インストーラー | bin/code-export / code-export で再生成    | 原則不可 | 2026-12-30 に実機と同期し棚卸し済み (45 件)。増減したら再生成する                                                          |
| **Microsoft Store アプリ一覧** | 🟢 `active`   | ⚪ `standard` | Windows                 | 手書き一覧＋ロジック | setup から実行     | —                                                | 可       | 2027-01-01 に現行確認済み (6 件)。Store 専用・MSIX・購入ライセンス系など Store 向けアプリだけに使う |
| **VS Code 拡張導入**           | 🟢 `active`   | ⚪ `standard` | Windows / WSL / Linux   | 手書き               | setup から実行     | —                                                | 可       | 2027-01-01 に現行確認済み。Windows 側の導入スクリプトも整備済み |
| **Stylus**                     | 🔵 `manual`   | 🟧 `personal` | ブラウザ                | 手書き               | 手作業インポート   | —                                                | 可       | 2026-12-30 に 3 件とも現行確認済み (discord.com、twitch.tv、universal)                                                                          |
| **VIA キーマップ**             | 🔵 `manual`   | 🟧 `personal` | Windows / macOS / Linux | エクスポート         | 手作業インポート   | VIA / VIA から再エクスポート                     | 原則不可 | 2026-12-30 に現行確認済み。Keychron K7 Max RGB のみ。NuPhy Air60 v2 は使っていないため削除                                                                          |
| **WinMerge**                   | 🔵 `manual`   | 🟩 `additive` | Windows                 | 手書き               | 手作業配置         | —                                                | 可       | 2026-12-30 に現行確認済み                                                                                  |
| **YouTube / OBS CSS**          | 🔵 `manual`   | 🟧 `personal` | Windows / ブラウザ      | 手書き               | 手作業配置         | —                                                | 可       | 2026-12-30 に現行確認済み                                                                                  |
| **直接ダウンロード**           | 🔵 `manual`   | 🟧 `personal` | Windows                 | 手書き一覧＋ロジック | 手作業実行         | —                                                | 可       | winget / Store に無いものだけ (ChangeKey、すじこ、HackGen、Noto Sans JP)。HTTP 取得は廃止済み                                       |
| **CapsLock→F13 レジストリ**    | 🔵 `manual`   | 🟧 `personal` | Windows                 | 手書き               | 手作業適用         | —                                                | 可       | 2027-01-01 に現行確認済み。AutoHotkey の入口。適用・復元手順は README に記載済み。実機反映は事前確認とバックアップ必須 |
| **Windows 掃除スクリプト**     | 🟡 `optional` | 🟧 `personal` | Windows                 | 手書き               | 手作業実行         | —                                                | 可       | 2027-01-01 に現行確認済み。WhatIf と失敗時終了コードは統一済み |
| **systemd user unit example**  | 🟡 `optional` | ⚪ `standard` | Linux                   | テンプレート         | 手作業生成         | —                                                | 可       | 2027-01-01 に現行確認済み。独立 Ubuntu 用。xremap の起動方法とセット |
| **systemd リンク**             | 🟡 `optional` | 🟧 `personal` | Linux                   | 手書き               | 手作業実行         | —                                                | 可       | 2027-01-01 に現行確認済み。chezmoi へ移行せず現行骨格を維持。dry-run、バックアップ、親ディレクトリ作成、結果一覧を安全化済み |
| **xremap**                     | 🟡 `optional` | 🟧 `personal` | Linux                   | 手書き               | 自動リンク         | —                                                | 可       | 2027-01-01 に現行確認済み。独立 Ubuntu 用で、WSL ではリンクしない |
| **日本語パッケージ**           | 🟡 `optional` | ⚪ `standard` | Ubuntu                  | 手書き               | 手作業実行         | —                                                | 可       | 2027-01-01 に現行確認済み。OS 更新 (apt-get upgrade) と分離済み |
| **Brewfile**                   | 🟣 `future`   | ⚪ `standard` | macOS                   | 生成                 | 手作業実行         | Homebrew Bundle / macOS 追加時に再生成方法を確認 | 要確認   | macOS は現在未対応。将来追加時の材料として残す                                                |

## 個別確認が残る論点

1. 手作業配置は 2026-12-30 に現行確認済みで、manual のまま明文化する。自動化はしない。

## 解決済みの論点

- ディレクトリ構造は 2027-01-01 に整理済み。役割別を親に、設定は `config/unix/`、`config/windows/`、`config/web/`、自作コマンドは `bin/` に分けた。
- 設定値の簡潔化は 2027-01-01 に判定済み。zsh alias、Windows Terminal、PowerShell プロファイル、VS Code 辞書の使っていないものを撤去し、Git ignore は現行確認済みで変更なし。
- 自動化は 2027-01-01 に入口寄せ済み。Linux は `setup.sh`、Windows は `setup.ps1` が入口で、手作業で残るのは manual 決定済みのものと optional と入口そのものの実行だけである。

## 運用

- 既存対象のファイル追加・修正では、台帳の更新は不要。
- 新しい対象を増やした時、状態・標準度・配置方法・生成元が変わった時だけ更新する。
- 状態を 🔴 `legacy` に変えたら、撤去時期または残す理由を対象別台帳の確認事項へ書く。
