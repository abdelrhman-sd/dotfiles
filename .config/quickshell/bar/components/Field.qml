import QtQuick
import QtQuick.Layouts
import qs.theme

// Single-line text input (SSID / password).
Rectangle {
  id: f

  property alias text: input.text
  property string placeholder: ""
  property bool password: false
  property bool readOnly: false
  signal accepted()
  signal escaped()

  function focusInput() { input.forceActiveFocus() }

  Layout.fillWidth: true
  implicitHeight: 30
  radius: Theme.radius
  color: Theme.surface
  border.width: 1
  border.color: input.activeFocus ? Theme.highlight : Theme.border

  TextInput {
    id: input
    anchors.fill: parent
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    verticalAlignment: TextInput.AlignVCenter
    color: f.readOnly ? Theme.textDim : Theme.text
    font.family: Theme.fontFamily
    font.pixelSize: Theme.fontSize
    echoMode: f.password ? TextInput.Password : TextInput.Normal
    readOnly: f.readOnly
    selectByMouse: true
    clip: true
    onAccepted: f.accepted()
    Keys.onEscapePressed: f.escaped()

    Text {
      visible: input.text === ""
      anchors.fill: parent
      verticalAlignment: Text.AlignVCenter
      text: f.placeholder
      color: Theme.textFaint
      font: input.font
    }
  }
}
