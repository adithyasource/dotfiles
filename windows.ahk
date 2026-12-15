#SingleInstance Force

if not A_IsAdmin
{
    Run *RunAs "%A_ScriptFullPath%"
    ExitApp
}

SetCapsLockState, AlwaysOff

RAlt & Space::Send, {Media_Play_Pause}
^!Left::Send, {Media_Prev}
^!Right::Send, {Media_Next}
^!M::Send, {Volume_Mute}
RShift::Send, {Volume_Up}
RCtrl::Send, {Volume_Down}
#g::Run, sndvol.exe

^+Space::
    WinGetTitle, ActiveWindow, A
    WinSet, AlwaysOnTop, , A
Return

#^w::ToggleApp("zapfast.exe", "C:\Users\getsg\AppData\Local\Programs\ZapFast\zapfast.exe")
#^d::ToggleApp("Discord.exe", "C:\Users\getsg\AppData\Local\Discord\Discord.exe")
#^s::ToggleApp("Spotify.exe", "C:\Users\getsg\AppData\Roaming\Spotify\Spotify.exe")

ToggleApp(exe, path)
{
    static windows := {}

    hwnd := ""

    if (windows.HasKey(exe))
    {
        cached := windows[exe]

        if (DllCall("IsWindow", "Ptr", cached))
            hwnd := cached
        else
            windows.Delete(exe)
    }

    if (!hwnd)
    {
        WinGet, hwnd, ID, ahk_exe %exe%

        if (hwnd)
            windows[exe] := hwnd
    }

    if (!hwnd)
    {
        Run, %path%
        return
    }

    if (DllCall("IsWindowVisible", "Ptr", hwnd))
    {
        WinHide, ahk_id %hwnd%
    }
    else
    {
        WinShow, ahk_id %hwnd%
        WinRestore, ahk_id %hwnd%
        WinActivate, ahk_id %hwnd%
    }
}
