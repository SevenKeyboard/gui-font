#Requires AutoHotkey v2.0.0+
#Include "%A_ScriptDir%"
#Include ".\lib\guiControlGetLogFont.ahk"
;==============================================================
; GuiFont — GUI font property helper for LOGFONT-based controls
;
; GitHub: https://github.com/SevenKeyboard/gui-font
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_GuiFont
{
    static _ := this._init()
    static _init()    {
        global
        GUIFONT_VERSION := "1.0.0"
        if (!this._verCheck(&GUICONTROLGETLOGFONT_VERSION, "1.0.0"))
            throw error("guiControlGetLogFont version 1.x is required (minimum 1.0.0).")
        return true
    }
    static _verCheck(&actual, required)    {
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
    static pointSize(logFont)    {
        height := this._getValue(logFont, "Height")
        if (height == "" || 0 <= height)
            return ""
        return round(-height * 72 / A_ScreenDPI)
    }
    static weight(logFont)    {
        return this._getValue(logFont, "Weight")
    }
    static isItalic(logFont)    {
        return this._getValue(logFont, "Italic")
    }
    static isStrikeOut(logFont)    {
        return this._getValue(logFont, "StrikeOut")
    }
    static isUnderline(logFont)    {
        return this._getValue(logFont, "Underline")
    }
    static quality(logFont)    {
        return this._getValue(logFont, "Quality")
    }
    static faceName(logFont)    {
        return this._getValue(logFont, "FaceName")
    }
    static _getValue(logFont, propName)    {
        return (isObject(logFont) && logFont.hasProp(propName))
            ? logFont.%propName%
            : ""
    }
    static toOptions(logFont)    {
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