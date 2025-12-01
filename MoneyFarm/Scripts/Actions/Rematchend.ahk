#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Text := A_ScriptDir . "\..\..\Assets\Text.png"
Menu := A_ScriptDir . "\..\..\Assets\Menu.png"


Loop
{
Sleep, 1000
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Text%
    if (ErrorLevel = 0)
    {
	WinClose, Rematch.ahk
	WinClose, Rematchmove.ahk
	Sleep, 1000
	break
    }
}
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Menu%
    if (ErrorLevel = 0)
    {
	break
    }
    else
    {
	MouseClick, left, 5, 5
    }
}
Sleep, 1000
FileRead, x, x.txt
FileRead, y, y.txt
Run, Save.ahk
Sleep, 1000
Open := false
Loop
{
    Sleep, 500
    if WinExist("Save.ahk")
    {
        Open := true
    }
    else
    {
        if (Open)
        {
            break
        }
    }
}


Sleep, 1000
MouseMove, x, y
Run, Rematch.ahk
ExitApp