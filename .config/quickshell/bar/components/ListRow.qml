import QtQuick
import QtQuick.Layouts
import qs.theme

// Clickable row for lists (Wi-Fi networks, Bluetooth devices).
Rectangle {
  id: lr

  property string text: ""
  property string trailing: ""
  property bool highlighted: false   // e.g. the connected item
  property bool selected: false      // keyboard cursor
  signal clicked()
  signal rightClicked()

  Layout.fillWidth: true
  implicitHeight: 28
  radius: Theme.radius
  color: (selected || area.containsMouse) ? Theme.surfaceHigh : Theme.surface
  border.width: selected ? 1 : 0
  border.color: Theme.highlight

  RowLayout {
    anchors.fill: parent
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    spacing: Theme.gap

    Label {
      Layout.fillWidth: true
      elide: Text.ElideRight
      text: lr.text
      color: lr.highlighted ? Theme.accent : Theme.textSoft
      font.bold: lr.highlighted
    }
    Label {
      text: lr.trailing
      color: Theme.textMuted
      font.pixelSize: Theme.fontSizeSmall
    }
  }

  MouseArea {
    id: area
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    onClicked: e => { if (e.button === Qt.RightButton) lr.rightClicked(); else lr.clicked() }
  }
}
