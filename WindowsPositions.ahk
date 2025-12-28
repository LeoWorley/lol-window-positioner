#Requires AutoHotkey v2.0
#SingleInstance Force

global DB_FILE := A_ScriptDir "\window_positions.ini"

; ===== Hotkeys (estos sí funcionan fuera del juego) =====
^!s::SaveActiveWindow()      ; Ctrl+Alt+S guarda ventana ACTIVA
^!r::RestoreActiveWindow()   ; Ctrl+Alt+R restaura ventana ACTIVA
^!d::DeleteActiveWindow()    ; Ctrl+Alt+D borra guardado de ventana ACTIVA

; (Opcional) Guardar/restaurar específicamente LoL juego con hotkeys fuera del juego
^!9::SaveLoLGamePos()        ; Ctrl+Alt+9 guarda la pos para el juego
^!0::ApplyLoLGamePosOnce()   ; Ctrl+Alt+0 aplica una vez (útil para probar)

; ===== Auto-aplicar cada 700ms SOLO para LoL juego =====
SetTimer(ApplyLoLGamePos, 700)

; =======================
; Utilidad: guardar/restaurar genérico por exe|class
; =======================
SaveActiveWindow() {
    hwnd := WinExist("A")
    if !hwnd
        return

    exe   := WinGetProcessName("ahk_id " hwnd)
    class := WinGetClass("ahk_id " hwnd)

    WinGetPos(&x, &y, &w, &h, "ahk_id " hwnd)
    key := exe "|" class

    IniWrite(x, DB_FILE, key, "x")
    IniWrite(y, DB_FILE, key, "y")
    IniWrite(w, DB_FILE, key, "w")
    IniWrite(h, DB_FILE, key, "h")

    TrayTip("WindowPositions", "Guardado: " exe " (" class ")", 2)
}

RestoreActiveWindow() {
    hwnd := WinExist("A")
    if !hwnd
        return

    exe   := WinGetProcessName("ahk_id " hwnd)
    class := WinGetClass("ahk_id " hwnd)
    key := exe "|" class

    x := IniRead(DB_FILE, key, "x", "")
    y := IniRead(DB_FILE, key, "y", "")
    w := IniRead(DB_FILE, key, "w", "")
    h := IniRead(DB_FILE, key, "h", "")

    if (x = "" || y = "" || w = "" || h = "")
        return

    WinMove(Integer(x), Integer(y), Integer(w), Integer(h), "ahk_id " hwnd)
    TrayTip("WindowPositions", "Restaurado: " exe, 2)
}

DeleteActiveWindow() {
    hwnd := WinExist("A")
    if !hwnd
        return

    exe   := WinGetProcessName("ahk_id " hwnd)
    class := WinGetClass("ahk_id " hwnd)
    key := exe "|" class

    x := IniRead(DB_FILE, key, "x", "")
    if (x = "")
        return

    IniDelete(DB_FILE, key)
    TrayTip("WindowPositions", "Borrado: " exe, 2)
}

; =======================
; LO L JUEGO: sin hotkeys dentro
; =======================

; Cambia estos nombres si en tu PC el ejecutable se llama diferente
global LOL_GAME_EXES := ["League of Legends.exe", "LeagueGame.exe"]

; Sección INI fija para la pos del juego (no depende de class)
global LOL_GAME_SECTION := "LOL_GAME"

SaveLoLGamePos() {
    ; Guarda la posición de la ventana que tengas activa (ideal: el juego en ventana,
    ; pero si no puedes usar hotkeys ahí, entonces guarda desde otra ventana a mano)
    ; Mejor: usa ApplyLoLGamePosOnce para moverlo y luego ajustas valores en INI.
    hwnd := FindLoLGameHwnd()
    if !hwnd {
        TrayTip("LoL", "No encontré la ventana del juego.", 2)
        return
    }

    WinGetPos(&x, &y, &w, &h, "ahk_id " hwnd)
    IniWrite(x, DB_FILE, LOL_GAME_SECTION, "x")
    IniWrite(y, DB_FILE, LOL_GAME_SECTION, "y")
    IniWrite(w, DB_FILE, LOL_GAME_SECTION, "w")
    IniWrite(h, DB_FILE, LOL_GAME_SECTION, "h")

    TrayTip("LoL", "Guardado pos del juego: " x "," y " " w "x" h, 2)
}

ApplyLoLGamePosOnce() {
    ApplyLoLGamePos(true)
}

ApplyLoLGamePos(force := false) {
    hwnd := FindLoLGameHwnd()
    if !hwnd
        return

    x := IniRead(DB_FILE, LOL_GAME_SECTION, "x", "")
    y := IniRead(DB_FILE, LOL_GAME_SECTION, "y", "")
    w := IniRead(DB_FILE, LOL_GAME_SECTION, "w", "")
    h := IniRead(DB_FILE, LOL_GAME_SECTION, "h", "")

    if (x = "" || y = "" || w = "" || h = "")
        return

    x := Integer(x), y := Integer(y), w := Integer(w), h := Integer(h)

    WinGetPos(&cx, &cy, &cw, &ch, "ahk_id " hwnd)

    ; Mover solo si hay diferencia (evita “pelea” con el juego)
    if force || Abs(cx - x) > 5 || Abs(cy - y) > 5 || Abs(cw - w) > 5 || Abs(ch - h) > 5 {
        try {
            WinMove(x, y, w, h, "ahk_id " hwnd)
        }
    }
}

FindLoLGameHwnd() {
    ; Busca una ventana que pertenezca a alguno de los ejecutables típicos del juego
    for exe in LOL_GAME_EXES {
        hwnd := WinExist("ahk_exe " exe)
        if hwnd
            return hwnd
    }
    return 0
}
