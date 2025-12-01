#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Repelgone := A_ScriptDir . "\..\..\Assets\Repelgone.png"
Chatb := A_ScriptDir . "\..\..\Assets\Chatb.png"

SendInput, {shift down}
SendInput, {s down}
Sleep, 15000
SendInput, {d down}
Sleep, 7800
SendInput, {d up}
Sleep, 1000
SendInput, {s up}
MouseMove, 847, 666
Loop
{
MouseMove, 837, 666
Sleep, 200
MouseMove, 837, 667
ImageSearch, foundX, foundY, 847, 666, 947, 766, %Chatb%
    if (ErrorLevel = 0)
    {
	break
    }
}
Loop
{
SendInput, {w down}
Sleep, 1000
SendInput, {w up}
SendInput, {s down}
Sleep, 1100
SendInput, {s up}
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Repelgone%
    if (ErrorLevel = 0)
    {
	break
    }
}
Sleep, 1000
MouseClick, left, 5, 5
Sleep, 1000
MouseMove, 1494, 561
Sleep, 50
MouseClick, left, 1494, 562
Sleep, 1000
SendInput, {s down}
Sleep, 1100
SendInput, {s up}
SendInput, {shift up}
Loop
{
MouseMove, 847, 666
Sleep, 200
MouseMove, 847, 667
ImageSearch, foundX, foundY, 847, 666, 947, 766, %Chatb%
    if (ErrorLevel = 0)
    {
	break
    }
}
ExitApp