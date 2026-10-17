pragma Singleton

import Quickshell
import QtQuick

// Single source of truth for colors, fonts and sizes.
// To re-theme the whole shell, edit the palette below.
Singleton {
  // ---- surfaces ----
  readonly property color bg:          "#0a0a0a"   // bar, panel background
  readonly property color surface:     "transparent"   // pills, tiles, rows, inputs
  readonly property color surfaceHigh: "#262626"   // hovered / selected rows, slider track
  readonly property color border:      "transparent"

  // ---- emphasis ----
  readonly property color accent:      "#ffffff"   // focused workspace, clock, selection
  readonly property color highlight:   "#e0e0e0"   // active tiles, primary buttons, slider fill
  readonly property color textOnHighlight: "#0a0a0a"   // text on top of `highlight`

  // ---- text, brightest to faintest ----
  readonly property color textBright:  "#ffffff"
  readonly property color text:        "#e0e0e0"
  readonly property color textSoft:    "#bdbdbd"
  readonly property color textDim:     "#9a9a9a"
  readonly property color textSubtle:  "#8a8a8a"
  readonly property color textMuted:   "#6b6b6b"
  readonly property color textFaint:   "#5a5a5a"   // disabled, placeholders
  readonly property color textGhost:   "#4a4a4a"   // key hints
  readonly property color inactive:    "#3a3a3a"   // empty workspace dot

  // ---- state colors (monochrome now; make them colorful in another theme) ----
  readonly property color positive:    "#e0e0e0"   // connected, charging
  readonly property color critical:    "#ffffff"   // low battery

  // ---- typography ----
  readonly property string fontFamily: "JetBrainsMono Nerd Font"
  readonly property int fontSize:      12
  readonly property int fontSizeSmall: 11
  readonly property int fontSizeTiny:  10
  readonly property int fontSizeLarge: 14
  readonly property int fontSizeIcon:  16

  // ---- geometry ----
  readonly property int barHeight:        34
  readonly property int pillHeight:       24
  readonly property int radius:           4
  readonly property int radiusTile:       6
  readonly property int radiusPanel:      8
  readonly property int edgeMargin:       10
  readonly property int gap:              8
  readonly property int panelWidth:       360
  readonly property int panelTopMargin:   40   // clears the bar
  readonly property int workspaceCount:   5
}
