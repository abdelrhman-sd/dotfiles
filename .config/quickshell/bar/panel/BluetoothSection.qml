import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components
import qs.services

// Paired and nearby Bluetooth devices.
ColumnLayout {
  id: root

  property int pairedBase: 0    // keyboard-nav index of the first paired row
  property int nearbyBase: 0    // keyboard-nav index of the first nearby row

  Layout.fillWidth: true
  spacing: 4
  visible: Bt.enabled

  RowLayout {
    Layout.fillWidth: true

    Label {
      Layout.fillWidth: true
      text: "Bluetooth devices"
      color: Theme.textMuted
      font.pixelSize: Theme.fontSizeSmall
    }
    Label {
      text: Bt.scanning ? "Stop scan" : "Scan for devices"
      color: Theme.textDim
      font.pixelSize: Theme.fontSizeSmall
      MouseArea {
        anchors.fill: parent
        onClicked: Bt.toggleScan()
      }
    }
  }

  Repeater {
    model: Bt.paired

    ListRow {
      required property var modelData
      required property int index

      selected: UiState.navIndex === root.pairedBase + index
      text: modelData.name
      trailing: modelData.connected ? "connected" : ""
      highlighted: modelData.connected
      onClicked: Bt.toggleConnection(modelData)
      onRightClicked: Bt.forget(modelData)
    }
  }

  Label {
    visible: Bt.nearby.length > 0
    text: "Nearby"
    color: Theme.textMuted
    font.pixelSize: Theme.fontSizeSmall
    Layout.topMargin: 4
  }

  Repeater {
    model: Bt.nearby

    ListRow {
      required property var modelData
      required property int index

      selected: UiState.navIndex === root.nearbyBase + index
      text: modelData.name
      trailing: "pair"
      onClicked: Bt.pair(modelData)
    }
  }

  Label {
    visible: Bt.paired.length > 0
    text: "Enter / click to connect, x / right-click to forget"
    color: Theme.textGhost
    font.pixelSize: Theme.fontSizeTiny
    Layout.topMargin: 2
  }

  Label {
    visible: Bt.status !== ""
    Layout.fillWidth: true
    wrapMode: Text.WordWrap
    text: Bt.status
    color: Theme.textDim
    font.pixelSize: Theme.fontSizeSmall
  }
}
