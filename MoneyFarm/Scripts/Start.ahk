#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Sleep, 1000
Loop
{
Run, % A_ScriptDir "\Paths\Route11.ahk"
WinWait, Route11.ahk
WinWaitClose, Route11.ahk
Sleep, 1000
Run, % A_ScriptDir "\Actions\MaxRepel.ahk"
WinWait, MaxRepel.ahk
WinWaitClose, MaxRepel.ahk
Sleep, 1000
Run, % A_ScriptDir "\Paths\Route11toRSD.ahk"
WinWait, Route11toRSD.ahk
WinWaitClose, Route11toRSD.ahk
Sleep, 1000
Run, % A_ScriptDir "\Actions\Rematch.ahk"
WinWait, Restartrem.ahk
WinWaitClose, Restartrem.ahk
Sleep, 1000
}