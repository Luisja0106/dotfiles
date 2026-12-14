pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

import "../config/config.js" as Config

Singleton {
  id: root

  property color bg: parseColor(Config.colors.bg, "#2e3440")
  property color fg: parseColor(Config.colors.fg, "#d8dee9")
  property color accent: parseColor(Config.colors.accent, "#88c0d0")
  property color highlight: parseColor(Config.colors.highlight, "#81a1c1")
  property color surface: parseColor(Config.colors.surface, "#3b4252")
  property color surface_variant: parseColor(Config.colors.surface_variant, "#434c5e")
  property color muted: parseColor(Config.colors.muted, "#4c566a")
  property color urgent: parseColor(Config.colors.urgent, "#bf616a")
  property color error: parseColor(Config.colors.error, "#bf616a")
  property color warning: parseColor(Config.colors.warning, "#ebcb8b")
  property color success: parseColor(Config.colors.success, "#a3be8c")
  property color dark_9: parseColor(Config.colors.dark_9, "#242933")
  property color dark_8: parseColor(Config.colors.dark_8, "#2e3440")
  property color dark_7: parseColor(Config.colors.dark_7, "#3b4252")
  property color dark_5: parseColor(Config.colors.dark_5, "#434c5e")
  property color white: parseColor(Config.colors.white, "#eceff4")
  property color border_active: parseColor(Config.colors.border_active, "#88c0d0")
  property color border_inactive: parseColor(Config.colors.border_inactive, "#4c566a")

  FontLoader {
    id: phosphorRegular
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor.ttf")
  }

  FontLoader {
    id: phosphorBold
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor-Bold.ttf")
  }

  FontLoader {
    id: phosphorFill
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor-Fill.ttf")
  }

  readonly property string phosphorRegularFont: phosphorRegular.name
  readonly property string phosphorBoldFont: phosphorBold.name
  readonly property string phosphorFillFont: phosphorFill.name

  function parseColor(value, fallback) {
    if (typeof value !== "string" || value.length === 0) {
      return fallback
    }

    const trimmed = value.trim()
    const rgbaMatch = trimmed.match(/^rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([0-9.]+))?\s*\)$/i)
    if (rgbaMatch) {
      const r = Number(rgbaMatch[1]) / 255
      const g = Number(rgbaMatch[2]) / 255
      const b = Number(rgbaMatch[3]) / 255
      const a = rgbaMatch[4] !== undefined ? Number(rgbaMatch[4]) : 1.0
      return Qt.rgba(r, g, b, a)
    }

    return trimmed
  }

  function applyColors(colors) {
    if (!colors || typeof colors !== "object") return

    const keys = [
      "bg", "fg", "accent", "highlight", "surface", "surface_variant",
      "muted", "urgent", "error", "warning", "success",
      "dark_9", "dark_8", "dark_7", "dark_5", "white",
      "border_active", "border_inactive"
    ]

    for (let i = 0; i < keys.length; i++) {
      const key = keys[i]
      if (colors[key] !== undefined) {
        root[key] = parseColor(colors[key], root[key])
      }
    }
  }

  function applyJson(rawText) {
    if (!rawText || !rawText.trim()) return

    try {
      const parsed = JSON.parse(rawText)
      const colors = parsed.colors ? parsed.colors : parsed
      applyColors(colors)
    } catch (err) {
      // Ignore transient parse errors while file is updating
    }
  }

  FileView {
    id: themeFile
    path: Quickshell.env("HOME") + "/.config/theme-active/quickshell.json"
    watchChanges: true
    onFileChanged: reload()
    onLoaded: root.applyJson(themeFile.text())
  }

  IpcHandler {
    target: "theme"

    function reload(): void {
      themeFile.reload()
    }
  }
}
