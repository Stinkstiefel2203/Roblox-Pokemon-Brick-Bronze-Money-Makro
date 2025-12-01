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
	else
	{
	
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
Sleep, 500
SendInput, {shift down}
SendInput, {s down}
SendInput, {a down}
Sleep, 2000
SendInput, {a up}
Sleep, 2000
SendInput, {a down}
Sleep, 2000
SendInput, {a up}
SendInput, {s up}
Sleep, 1000
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Menu%
    if (ErrorLevel = 0)
    {
	break
    }
}
SendInput, {d down}
Sleep, 2000
SendInput, {d up}
SendInput, {shift up}
ExitApp


    


