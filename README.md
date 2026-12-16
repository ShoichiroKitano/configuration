# UHK backup file path
/mnt/c/Users/username/AppData/Roaming/uhk-agent/1234567890.json

# Digma backup file path
/mnt/c/Users/{USERNAME}/Documents/ac494f0350555158352e3120ff141d26/12345678901234-.json

# Vim setup for Windows
PowerShellで実行する。`~/_vimrc`(win_vimrcへのシンボリックリンク)と`~/vimfiles`以下にプラグインを配置する。
シンボリックリンクの作成に開発者モード(設定 → システム → 開発者向け)が必要。
```
powershell -ExecutionPolicy Bypass -File set_up_script\set_up_vim.ps1
```

# PowerShell setup for Windows
PowerShell 7(pwsh)のプロファイル(`$PROFILE`)を、win_powershell_profile.ps1へのシンボリックリンクにする。
開発者モードを有効にしたうえで、pwshで実行する(Windows PowerShell 5.1では管理者権限がないとシンボリックリンクを作れない)。
```
pwsh -ExecutionPolicy Bypass -File set_up_script\set_up_powershell.ps1
```

# AutoHotkey setup for Windows
Emacs風のキー(Claude・Chrome・Firefox)とMac風のWinキーの設定(win_emacs.ahk)を使う。AutoHotkey v2が必要(`winget install AutoHotkey.AutoHotkey`)。
`~/Documents/AutoHotkey/emacs.ahk`(win_emacs.ahkへのシンボリックリンク)と、サインイン時に自動起動するスタートアップのショートカット(`emacs-keybind.lnk`)を作り、その場で起動する。
スタートメニューにも同じショートカットを作るので、止まったときは`Win`キーで`emacs`と検索して起動できる(右クリックでタスクバーにピン留めもできる)。
シンボリックリンクの作成に開発者モードが必要。自動起動をやめるには、`Win+R`で`shell:startup`を開いてショートカットを消す。
```
powershell -ExecutionPolicy Bypass -File set_up_script\set_up_autohotkey.ps1
```
