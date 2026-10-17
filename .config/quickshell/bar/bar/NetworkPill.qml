import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components
import qs.services

// Current connection. Click to open the control panel.
Pill {
  readonly property bool offline: Network.netType === ""

  onClicked: UiState.togglePanel()

  Label {
    text: Network.netType === "wifi" ? Icons.wifi : (offline ? Icons.warning : Icons.ethernet)
    color: offline ? Theme.textFaint : Theme.positive
  }
  Label {
    text: offline ? "offline" : Network.netName
    Layout.maximumWidth: 140
    elide: Text.ElideRight
  }
}
