#Requires AutoHotkey v1.1.36+
#Include %A_ScriptDir%
#Include .\lib\guiControlGetLogFont.ahk
;==============================================================
; GuiFont — GUI font property helper for LOGFONT-based controls
;
; GitHub: https://github.com/SevenKeyboard/gui-font
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_GuiFont
{
    static _ := VersionManager_GuiFont._init()
    _init()    {
        global
        GUIFONT_VERSION := "1.0.0"
        if (!this._verCheck(GUICONTROLGETLOGFONT_VERSION, "1.0.0"))
            throw exception("guiControlGetLogFont version 1.x is required (minimum 1.0.0).")
        return true
    }
    _verCheck(byRef actual, required)    {
        if !isSet(actual)
            return false
        actualMajor     := strSplit(actual, ".",, 2)[1]
        requiredMajor   := strSplit(required, ".",, 2)[1]
        if (actualMajor !== requiredMajor)
            return false
        return verCompare(actual, ">=" required)
    }
}
class GuiFont
{
    pointSize(logFont)    {
        height := this._getValue(logFont, "Height")
        if (height == "" || 0 <= height)
            return ""
        return round(-height * 72 / A_ScreenDPI)
    }
    weight(logFont)    {
        return this._getValue(logFont, "Weight")
    }
    isItalic(logFont)    {
        return this._getValue(logFont, "Italic")
    }
    isStrikeOut(logFont)    {
        return this._getValue(logFont, "StrikeOut")
    }
    isUnderline(logFont)    {
        return this._getValue(logFont, "Underline")
    }
    quality(logFont)    {
        return this._getValue(logFont, "Quality")
    }
    faceName(logFont)    {
        return this._getValue(logFont, "FaceName")
    }
    _getValue(logFont, propName)    {
        return (isObject(logFont) && logFont.hasKey(propName))
            ? logFont[propName]
            : ""
    }
    toOptions(logFont)    {
        if (!isObject(logFont))
            return ""
        pointSize   := this.pointSize(logFont)
        weight      := this.weight(logFont)
        quality     := this.quality(logFont)
        if (pointSize == "" || weight == "" || quality == "")
            return ""
        return lTrim(""
            . " s" . pointSize
            . " w" . weight
            . (this.isItalic(logFont) ? " italic" : "")
            . (this.isStrikeOut(logFont) ? " strike" : "")
            . (this.isUnderline(logFont) ? " underline" : "")
            . " q" . quality)
    }
}