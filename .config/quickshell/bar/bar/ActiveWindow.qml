import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components

// Title of the focused window (hidden when empty).
Pill {
  visible: title.text !== ""

  Label {
    id: title
    Layout.maximumWidth: 320
    elide: Text.ElideRight
    text: Hyprland.activeToplevel?.title ?? ""
    color: Theme.textDim
  }
}
