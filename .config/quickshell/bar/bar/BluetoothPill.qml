import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components
import qs.services

// Bluetooth state + first connected device. Click to open the control panel.
Pill {
  visible: Bt.adapter !== null
  onClicked: UiState.togglePanel()

  Label {
    text: Icons.bluetooth
    color: Bt.enabled ? Theme.positive : Theme.textFaint
  }
  Label {
    visible: Bt.enabled
    Layout.maximumWidth: 120
    elide: Text.ElideRight
    text: Bt.connected.length > 0 ? Bt.connected[0].name : "on"
    color: Bt.connected.length > 0 ? Theme.text : Theme.textMuted
  }
}
