#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Skip := A_ScriptDir . "\..\..\Assets\Skip.png"
Menu := A_ScriptDir . "\..\..\Assets\Menu.png"
Nofav := A_ScriptDir . "\..\..\Assets\Nofav.png"

Run, https://www.bronzeforever.net/play?intent=join#
Sleep, 10000
Loop
{
Sleep, 1000
	if WinExist("Roblox")
	{
	break
	}
}
Found := false
Loop
{
Sleep, 1000
	ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Skip%
	if (ErrorLevel = 0)
	{
	Found := true
	MouseMove, 383, 1037
	MouseClick, left, 383, 1036
	Sleep, 100
	MouseClick, left, 5, 5
	}
	else
	{
	if (Found)
		{
		break
		}
	}
}
Loop
{
Sleep,1000
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Menu%
	if (ErrorLevel = 0)
	{
	break
	}
	else
	{
	MouseClick, left, 1508, 706
	Sleep, 50
	MouseClick, left, 1508, 707
	}
}
Loop, 20
{
Sleep, 1000
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Nofav%
	if (ErrorLevel = 0)
	{
	Sleep, 100
	MouseMove, 869, 676
	Sleep, 100
	MouseClick, left, 869, 677
	Sleep, 100
	MouseMove, 5, 5
	}
}
Run, Heal.ahk
Found := false
Loop
{
Sleep, 1000
IfWinExist, Heal.ahk
	{
	Found := true
	}
	else
	{
	if (Found)
		{
		ExitApp
		}
	}
}