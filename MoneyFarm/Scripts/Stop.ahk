#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

if WinExist("Roblox")
{
Run, Start.ahk
}
else
{
MsgBox, Roblox is not opened!
Run, % A_ScriptDir "\..\Run.ahk"
ExitApp
}
F3::
WinClose, Route11toRSD.ahk
WinClose, Route11.ahk
WinClose, Heal.ahk
WinClose, MaxRepel.ahk
WinClose, Rematch.ahk
WinClose, Rematchend.ahk
WinClose, Restartrem.ahk
WinClose, Save.ahk
WinClose, Start.ahk
WinClose, Rematchmove.ahk
Run, % A_ScriptDir "\..\Run.ahk"
ExitApp
return