import QtQuick
import QtQuick.Layouts
import qs.theme

// Big toggle tile (Wi-Fi, Bluetooth, Sound).
Rectangle {
  id: tile

  property string icon: ""
  property string title: ""
  property bool active: false
  property bool selected: false
  signal clicked()

  Layout.fillWidth: true
  implicitHeight: 58
  radius: Theme.radiusTile
  color: active ? (selected ? Theme.accent : Theme.highlight) : Theme.surface
  border.width: selected ? 2 : 1
  border.color: selected ? Theme.accent : (active ? Theme.highlight : Theme.border)

  ColumnLayout {
    anchors.centerIn: parent
    spacing: 2

    Label {
      Layout.alignment: Qt.AlignHCenter
      text: tile.icon
      font.pixelSize: Theme.fontSizeIcon
      color: tile.active ? Theme.textOnHighlight : Theme.textDim
    }
    Label {
      Layout.alignment: Qt.AlignHCenter
      text: tile.title
      font.pixelSize: Theme.fontSizeSmall
      color: tile.active ? Theme.textOnHighlight : Theme.textDim
    }
  }

  MouseArea {
    anchors.fill: parent
    onClicked: tile.clicked()
  }
}
