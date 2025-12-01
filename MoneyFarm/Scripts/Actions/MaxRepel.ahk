#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Repel := A_ScriptDir . "\..\..\Assets\Repel.png"
Menu := A_ScriptDir . "\..\..\Assets\Menu.png"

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
Sleep, 700
MouseMove, 84, 605
MouseClick, left, 84, 606
Sleep, 1000
MouseMove, 576, 95
MouseClick, left, 576, 94
Sleep, 1000
MouseMove, 1404, 442
Sleep, 100
Loop, 100
{
SendInput, {WheelUp}
Sleep, 30
}
Loop
{
Sleep, 200
ImageSearch, X, Y, 0, 0, A_ScreenWidth, A_ScreenHeight, %Repel%
    if (ErrorLevel = 0)
    {
	MouseMove, X, Y + 1
	MouseClick, left, X, Y
	break
    }
	else
	{
	SendInput, {WheelDown}
	}
}
Sleep, 700
MouseMove, 592, 894
MouseClick, left, 592, 895
Sleep, 500
MouseClick, left, 5, 5
Sleep, 500
MouseClick, left, 5, 5
Sleep, 1000
MouseMove, 1342, 96
MouseClick, left, 1342, 97
ExitApp