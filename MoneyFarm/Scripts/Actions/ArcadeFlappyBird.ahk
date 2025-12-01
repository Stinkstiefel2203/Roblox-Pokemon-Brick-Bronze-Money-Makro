#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

ArcadePlay := A_ScriptDir . "\..\..\Assets\PlayArcade.png"
ArcadePalm := A_ScriptDir . "\..\..\Assets\PalmArcade.png"
ArcadeFlappy := A_ScriptDir . "\..\..\Assets\FlappyArcade.png"

tap := false

F1:: ; Toggle `tap` on/off
tap := !tap
if (tap) 
    SetTimer, SearchLoop, 100
else 
    SetTimer, SearchLoop, Off
return

SearchLoop:
    ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %ArcadePlay%
    if (ErrorLevel = 0)
    {
        MouseClick, left, foundX, foundY
    }
    else
    {
	XPalm := 0
	YPalm := 0
	XFlappy := 0
	YFlappy := 600
	Loop
	{
	Sleep, 10
	ImageSearch, XPalm, YPalm, 0, 0, A_ScreenWidth, A_ScreenHeight, *5 %ArcadePalm%
	ImageSearch, XFlappy, YFlappy, 0, 0, A_ScreenWidth, A_ScreenHeight, *20 %ArcadeFlappy%
	if (ErrorLevel = 1)
	{
	break
	}
	if (YPalm - 30 < YFlappy)
	{
	MouseClick
	}
	}
    }
return
