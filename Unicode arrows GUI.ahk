; ============================================================================
; FrankenSIM Glyph Input — AutoHotkey v1
; Save file as: UTF-8 with BOM  (crucial — plain UTF-8 breaks glyphs)
; ============================================================================

#SingleInstance Force
#NoEnv
SendMode Input
SetWinDelay, -1
CoordMode, Mouse, Screen
SetControlDelay, -1
SetWorkingDir %A_ScriptDir%

PickerOpen := false

; -- Glyph metadata --
Global GlyphData := []              ; parallel array: {glyph, desc, x, y, w, h}
Global LastHoveredIdx := -1

; Helper: adds a button AND registers its description for the hover system
FW_AddGlyph(glyph, desc, x, y, w := 40, h := 40) {
    Gui, Picker:Add, Button, x%x% y%y% w%w% h%h% gP_ins, %glyph%
    Global GlyphData
    GlyphData.Push({glyph: glyph, desc: desc, x: x, y: y, w: w, h: h})
}

OnMessage(0x0200, "WM_MOUSEMOVE")   ; WM_MOUSEMOVE

; ============================================================================
; HOTKEYS — high-frequency FrankenSIM glyphs
; ============================================================================

!Left::       Send {Alt up}{Text}←
!Right::      Send {Alt up}{Text}→
!Up::         Send {Alt up}{Text}↑
!Down::       Send {Alt up}{Text}↓
<!+Up::   Send {Alt up}{Text}↔
<!+,::        Send {Alt up}{Text}≤
<!+.::        Send {Alt up}{Text}≥
<!+=:: Send {Alt up}{Text}±
<!+Right::  Send {Alt up}{Text}➤                 ; function call
<!+Left::  Send {Alt up}{Text}⇤                 ; function return
!F7::  Send {Alt up}{Text}↺                 ; loop / cycle
!Esc::  Send {Alt up}{Text}∅                 ; null / skip
!F9::  Send {Alt up}{Text}ℱ                 ; fondness set
!F10:: Send % "{Alt up}{Text}" . Chr(0x2131) . Chr(0x0304)   ; ℱ̄ friction set
!F11:: Send {Alt up}{Text}Ψ                 ; all axes
!F12:: Send {Alt up}{Text}Φ                 ; philautia

; ============================================================================
; PICKER — Alt+G toggles the glyph palette
; ============================================================================

!g::
    if (PickerOpen)
        Gosub, PickerHide
    else
        Gosub, PickerShow
return

PickerShow:
    Gui, Picker:Destroy
    GlyphData := []
    LastHoveredIdx := -1

    Gui, Picker:+AlwaysOnTop -Caption +ToolWindow +Border +E0x08000000 +LabelPicker +HwndPickerHwnd
    Gui, Picker:Color, 1E1E1E
    Gui, Picker:Margin, 14, 14

    ; -- FLOW --
    Gui, Picker:Font, s8 c808080, Segoe UI
    Gui, Picker:Add, Text, x14 y10, FLOW
    Gui, Picker:Font, s16 cE8E8E8, Segoe UI Symbol
    FW_AddGlyph("←", "Previous turn · lead-in",       14,  30)
    FW_AddGlyph("↑", "Escalate · above · more",       56,  30)
    FW_AddGlyph("→", "Then · implies · assignment",   98,  30)
    FW_AddGlyph("↓", "Decrease · reduce · below",    140,  30)
    FW_AddGlyph("↔", "Bidirectional · mirror pair",  182,  30)
    FW_AddGlyph("➤", "Function call (forward)",      224,  30)
    FW_AddGlyph("⇤", "Function return",              266,  30)
    FW_AddGlyph("⇥", "Move To Page (forward)",      308,  30)
    FW_AddGlyph("↺", "Loop · cycle · repeat",        350,  30)

    ; -- LOGIC --
    Gui, Picker:Font, s8 c808080, Segoe UI
    Gui, Picker:Add, Text, x14 y82, LOGIC
    Gui, Picker:Font, s16 cE8E8E8, Segoe UI Symbol
    FW_AddGlyph("∀", "For all · apply to each",       14, 102)
    FW_AddGlyph("∃", "There exists · at least one",   56, 102)
    FW_AddGlyph("∈", "Element of · belongs to set",   98, 102)
    FW_AddGlyph("∉", "Not element of · excluded",    140, 102)
    FW_AddGlyph("∅", "Null · no modifier · skip",    182, 102)
    FW_AddGlyph("∪", "Union of sets",                224, 102)
    FW_AddGlyph("∧", "Logical AND",                  266, 102)

    ; -- COMPARE / MATH --
    Gui, Picker:Font, s8 c808080, Segoe UI
    Gui, Picker:Add, Text, x14 y154, COMPARE + MATH
    Gui, Picker:Font, s16 cE8E8E8, Segoe UI Symbol
    FW_AddGlyph("≤", "Less than or equal",            14, 174)
    FW_AddGlyph("≥", "Greater than or equal",         56, 174)
    FW_AddGlyph("±", "Plus or minus · variance",      98, 174)
    FW_AddGlyph("Σ", "Sum of all values",            154, 174)
    FW_AddGlyph("Δ", "Difference · delta",           196, 174)
    FW_AddGlyph("δ", "Collision gap (emotion diff)", 238, 174)
    FW_AddGlyph("Ψ", "Set of all axes",              280, 174)
    FW_AddGlyph("Φ", "Philautia (self-love)",        322, 174)
    FW_AddGlyph("π", "Pi · seed constant",           364, 174)

    ; -- SETS / SUBSCRIPTS --
    Gui, Picker:Font, s8 c808080, Segoe UI
    Gui, Picker:Add, Text, x14  y226, SETS
    Gui, Picker:Add, Text, x154 y226, SUBSCRIPTS
    Gui, Picker:Font, s16 cE8E8E8, Segoe UI Symbol
    FW_AddGlyph("ℱ", "Set of all Fondness axes",      14, 246)
    FW_AddGlyph("ℱ̄", "Set of all Friction axes",      56, 246)
    FW_AddGlyph("₀", "Subscript 0 · initial",        154, 246)
    FW_AddGlyph("₁", "Subscript 1",                  196, 246)
    FW_AddGlyph("₂", "Subscript 2",                  238, 246)
    FW_AddGlyph("ₙ", "Subscript n · iteration index",280, 246)
    FW_AddGlyph("₊", "Subscript plus",               322, 246)
    FW_AddGlyph("₋", "Subscript minus",              364, 246)

    ; -- STATUS LINE --
    Gui, Picker:Font, s9 c909090, Segoe UI
    Gui, Picker:Add, Text, x14 y296 w400 h20 vPickerStatus, Hover a glyph for its purpose

    ; -- Position the picker near the cursor --
    Global PickerW := 418     ; layout width  — update if you add/move glyphs
    Global PickerH := 330     ; layout height — update if you add/move glyphs

    MouseGetPos, curX, curY
    offset := 1

    ; Find which monitor the cursor is on
    SysGet, monCount, MonitorCount
    monIndex := 1
    Loop, %monCount% {
        SysGet, mon, Monitor, %A_Index%
        if (curX >= monLeft && curX < monRight && curY >= monTop && curY < monBottom) {
            monIndex := A_Index
            break
        }
    }
    SysGet, wa, MonitorWorkArea, %monIndex%

    ; Default: below-right of cursor
    posX := curX + offset
    posY := curY + offset

    ; Flip left if it would overflow the right edge
    if (posX + PickerW > waRight)
        posX := curX - PickerW - offset

    ; Flip up if it would overflow the bottom
    if (posY + PickerH > waBottom)
        posY := curY - PickerH - offset

    ; Final clamp so a flip can't push it off the left/top
    if (posX < waLeft)
        posX := waLeft
    if (posY < waTop)
        posY := waTop

    ; -- Show without coordinates, then move with WinMove --
    Gui, Picker:Show
    WinMove, ahk_id %PickerHwnd%, , %posX%, %posY%
    DarkMode(PickerHwnd)
    PickerOpen := true
return

; Shared handler — reads clicked button's caption, sends it, hides picker
P_ins:
    GlyphBuffer := A_GuiControl
    Gui, Picker:Hide
    PickerOpen := false
    SetTimer, P_ins_flush, -50
return

P_ins_flush:
    SendInput {Text}%GlyphBuffer%
return

PickerEscape:
PickerClose:
PickerHide:
    Gui, Picker:Hide
    PickerOpen := false
return

DarkMode(hwnd) {
    ; DWM dark mode for the window frame (Windows 10 20H1+ / Windows 11)
    DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", hwnd, "Int", 20, "Int*", 1, "Int", 4)

    ; Dark mode for every child control (buttons, text, etc.)
    WinGet, ctrlList, ControlList, ahk_id %hwnd%
    Loop, Parse, ctrlList, `n
    {
        ControlGet, ctrlHwnd, Hwnd,, %A_LoopField%, ahk_id %hwnd%
        DllCall("uxtheme\SetWindowTheme", "Ptr", ctrlHwnd, "Str", "DarkMode_Explorer", "Ptr", 0)
    }
}

WM_MOUSEMOVE(wParam, lParam, msg, hwnd) {
    Global PickerHwnd, PickerOpen, GlyphData, LastHoveredIdx

    if (!PickerOpen)
        return

    if (hwnd != PickerHwnd && !DllCall("IsChild", "Ptr", PickerHwnd, "Ptr", hwnd))
        return

    ; Direct Win32 screen coords — immune to CoordMode
    VarSetCapacity(pt, 8, 0)
    DllCall("GetCursorPos", "Ptr", &pt)
    mxScreen := NumGet(pt, 0, "Int")
    myScreen := NumGet(pt, 4, "Int")

    ; Convert to picker-client
    DllCall("ScreenToClient", "Ptr", PickerHwnd, "Ptr", &pt)
    mx := NumGet(pt, 0, "Int")
    my := NumGet(pt, 4, "Int")

    idx := -1
    for i, g in GlyphData {
        if (mx >= g.x && mx <= g.x + g.w && my >= g.y && my <= g.y + g.h) {
            idx := i
            break
        }
    }

    if (idx = LastHoveredIdx)
        return

    LastHoveredIdx := idx

    if (idx > 0)
        GuiControl, Picker:, PickerStatus, % GlyphData[idx].desc
    else
        GuiControl, Picker:, PickerStatus, Hover a glyph for its purpose
}
