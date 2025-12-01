#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Menu := A_ScriptDir . "\..\..\Assets\Menu.png"
Savesucc := A_ScriptDir . "\..\..\Assets\Savesucc.png"
MouseGetPos, x, y
Sleep, 1000

Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Menu%
    if (ErrorLevel = 0)
    {
	MouseMove, 30, 501
	MouseClick, left, 30, 500
	break
    }
}
Sleep, 1000
MouseMove, 82, 801
MouseClick, left, 82, 802
Sleep, 2000
MouseMove, 1492, 430
MouseClick, left, 1492, 431
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Savesucc%
    if (ErrorLevel = 0)
    {
	MouseClick, left, 5, 5
	break
    }
}
Sleep, 1000
MouseMove, x, y
Sleep, 50
MouseMove, x + 1, y
Sleep, 50
MouseMove, x + 1, y + 1
Sleep, 50
MouseMove, x, y + 1
Sleep, 50
MouseMove, x, y
ExitApp