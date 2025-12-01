#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Run := A_ScriptDir . "\..\..\Assets\Run.png"
Switchpoke := A_ScriptDir . "\..\..\Assets\Switchpoke.png"
Fight := A_ScriptDir . "\..\..\Assets\Fight.png"
Cancel := A_ScriptDir . "\..\..\Assets\Cancel.png"

FileDelete, x.txt
FileDelete, y.txt
Sleep, 100
MouseGetPos, x, y
FileAppend, %x%, x.txt
FileAppend, %y%, y.txt
MouseMove, x, y + 1
Sleep, 100
MouseMove, x, y
MouseClick
Sleep, 500
Loop
{
Sleep, 200
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Run%
    if (ErrorLevel = 0)
    {
	break
    }
    else
    {
    MouseClick, left, 1492, 431
    Sleep, 100
    MouseClick, left, 1492, 430
    }
}
Sleep, 1000
Run, Rematchmove.ahk
Run, Rematchend.ahk
Loop
{
	Loop
		{
		Sleep, 50
		ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Run%
 		   if (ErrorLevel = 0)
  			  {
			  Sleep, 1000
			  break
  			  }
		}
	Loop
	{
		Loop
		{
		Sleep, 50
		ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fight%
 		   if (ErrorLevel = 0)
  			  {
			  MouseMove, 1251, 871
			  Sleep, 100
			  MouseClick, left, 1251, 870
			  Sleep, 2000
				ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Cancel%
 				if (ErrorLevel = 0)
  				{
				break
				}
  			  }
		}
		Loop
		{
		MouseMove, 845, 801
		Sleep, 100
		MouseClick, left, 845, 802
		Sleep, 2500
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fight%
if (ErrorLevel = 0)
{
}
else
{
break
}
		MouseMove, 1637, 799
		Sleep, 100
		MouseClick, left, 1637, 798
		Sleep, 2500
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fight%
if (ErrorLevel = 0)
{
}
else
{
break
}
		MouseMove, 849, 923
		Sleep, 100
		MouseClick, left, 849, 924
		Sleep, 2500
ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Fight%
if (ErrorLevel = 0)
{
Run, Restartrem.ahk
WinClose, Rematchend.ahk
WinClose, Rematchmove.ahk
ExitApp
}
else
{
break
}
		}
	}
}
ExitApp