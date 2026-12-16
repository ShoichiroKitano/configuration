#Requires AutoHotkey v2.0
#SingleInstance Force

; Emacs風のキー操作を使うアプリ
GroupAdd "emacs", "ahk_exe Claude.exe"    ; Claude デスクトップアプリ (Claude Code)
GroupAdd "emacs", "ahk_exe chrome.exe"    ; Google Chrome
GroupAdd "emacs", "ahk_exe firefox.exe"   ; Firefox

#HotIf WinActive("ahk_group emacs")
^a::Send "{Home}"            ; 行頭へ
^e::Send "{End}"             ; 行末へ
^p::Send "{Up}"              ; 上へ
^n::Send "{Down}"            ; 下へ
^b::Send "{Left}"            ; 左へ
^f::Send "{Right}"           ; 右へ
^h::Send "{Backspace}"       ; 1文字削除
^k::Send "+{End}{Delete}"    ; カーソルから行末まで削除
^w::Send "^{Backspace}"      ; カーソルの前の単語を削除（元の「タブを閉じる」は Ctrl+F4 で）
#HotIf

; ===== Mac風（Winキー = Command）=====
; Windows Terminal では Ctrl+C が「中断」になるので、ターミナル用のキーを送る
#HotIf WinActive("ahk_exe WindowsTerminal.exe")
#c::Send "^+c"               ; コピー
#v::Send "^+v"               ; 貼り付け
#f::Send "^+f"               ; 検索
#HotIf

; それ以外のすべてのアプリ
#c::Send "^c"                ; コピー
#v::Send "^v"                ; 貼り付け
#f::Send "^f"                ; 検索

; Ctrl+Alt+S で一時的にオン/オフ（元の Ctrl+A などを使いたいとき）
^!s::Suspend
