#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Menu := A_ScriptDir . "\..\..\Assets\Menu.png"
Fly1 := A_ScriptDir . "\..\..\Assets\Fly1.png"
Fly2 := A_ScriptDir . "\..\..\Assets\Fly2.png"
Fly3 := A_ScriptDir . "\..\..\Assets\Fly3.png"
Fly4 := A_ScriptDir . "\..\..\Assets\Fly4.png"
Fly5 := A_ScriptDir . "\..\..\Assets\Fly5.png"
Fly6 := A_ScriptDir . "\..\..\Assets\Fly6.png"
Chatb := A_ScriptDir . "\..\..\Assets\Chatb.png"

MouseMove, 30, 501
MouseClick, left, 30, 500
Sleep, 700
MouseMove, 83, 410
MouseClick, left, 83, 411
Sleep, 700
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly1%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	else
	{
	Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly2%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	else
	{
	Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly3%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	else
	{
	Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly4%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	else
	{
	Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly5%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	else
	{
	Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fly6%
    if (ErrorLevel = 0)
    {
	MouseMove, foundX, foundY + 1
	MouseClick, left, foundX, foundY
	break
    }
	}
	}
	}
	}
	}
}
Sleep, 1000
MouseMove, 750, 256
MouseClick, left, 750, 255
Sleep, 1000
MouseMove, 1492, 430
MouseClick, left, 1492, 431
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Menu%
    if (ErrorLevel = 0)
    {
	break
    }
}
SendInput, {w down}
Found := false
Loop
{
MouseMove, 983, 475
Sleep, 500
MouseMove, 983, 474
	ImageSearch, foundX, foundY, 983, 475, 1083, 575, %Chatb%
	if (ErrorLevel = 0)
	{
	SendInput, {w up}
	Found := true
	MouseClick
	}
	else
	{
	if (Found)
		{
		Sleep, 1000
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
				MouseClick, left, 1492, 431
				Sleep, 50
				MouseClick, left, 1492, 430
				}
			}
		break
		}
	}
}
SendInput, {s down}
Sleep,	2000
SendInput, {s up}
Run, Save.ahk
Found := false
Loop
{
Sleep, 1000
IfWinExist, Save.ahk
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