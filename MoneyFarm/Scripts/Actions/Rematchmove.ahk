#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
SetTitleMatchMode, 2
DetectHiddenWindows, On

Switchpoke := A_ScriptDir . "\..\..\Assets\Switchpoke.png"
Noswitch := A_ScriptDir . "\..\..\Assets\Noswitch.png"
Text := A_ScriptDir . "\..\..\Assets\Text.png"

Loop
{
	Sleep, 1000
	ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Switchpoke%
   	 if (ErrorLevel = 0)
   	{
		MouseMove, 1483, 600
		Sleep, 100
		MouseClick, left, 1483, 601
		Sleep, 3000
		ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Text%
   		 if (ErrorLevel = 0)
   			{
			}
			else
			{
			MouseMove, 954, 910
			Sleep, 100
			MouseClick, left, 954, 911
			}
    	}
	else
	{
		ImageSearch, foundX, foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, %Noswitch%
   		 if (ErrorLevel = 0)
   		{
		MouseMove, foundX, foundY + 1
		Sleep, 100
		MouseClick, left, foundX, foundY
		}
	}
}