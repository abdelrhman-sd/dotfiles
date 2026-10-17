import QtQuick
import QtQuick.Layouts
import qs.theme

// Small text button.
Rectangle {
  id: btn

  property string text: ""
  property bool primary: false
  signal clicked()

  Layout.fillWidth: true
  implicitHeight: 28
  radius: Theme.radius
  color: primary ? Theme.highlight : Theme.surface
  border.width: 1
  border.color: primary ? Theme.highlight : Theme.border

  Label {
    anchors.centerIn: parent
    text: btn.text
    font.pixelSize: 12
    color: btn.primary ? Theme.textOnHighlight : Theme.text
  }

  MouseArea {
    anchors.fill: parent
    onClicked: btn.clicked()
  }
}
