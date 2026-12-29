<########################################
アプリケーションやそのインストーラーを curl.exe でダウンロードする PowerShell スクリプト。

winget のソースに登録がないアプリケーションはこちらをつかってインストールする。
ユーザーのダウンロードフォルダへ保存される。

現行は指定されたバージョンをダウンロードする。
そのため一旦リリースページを確認し、最新バージョンがあればそちらを優先してダウンロードする。

########################################>


########################################
# ユーザーのダウンロードフォルダへ移動
########################################
cd ~\Downloads


########################################
# アプリケーション
########################################
# Change Key v1.50
# http://satoshi3.sakura.ne.jp/f_soft/dw_win.htm
# https://forest.watch.impress.co.jp/library/software/changekey/
curl.exe -OL https://dforest.watch.impress.co.jp/library/c/changekey/10668/ChgKey15.LZH

# すじこ v5.0
# http://blog.livedoor.jp/yamma_ma/archives/susico.html
# 直接ダウンロードできないため、ダウンロードページを開く
Start-Process https://uu.getuploader.com/softwares_yamma_ma/download/145


########################################
# フォント
########################################
# HackGen v2.10.0
# https://qiita.com/tawara_/items/374f3ca0a386fab8b305
# https://github.com/yuru7/HackGen/releases
curl.exe -OL https://github.com/yuru7/HackGen/releases/download/v2.10.0/HackGen_v2.10.0.zip

# Noto Sans Japanese
# https://fonts.google.com/noto/specimen/Noto+Sans+JP
curl.exe -OL https://fonts.google.com/download?family=Noto%20Sans%20JP

