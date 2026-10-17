import QtQuick
import qs.theme

// Themed text. Use this instead of raw Text everywhere.
Text {
  color: Theme.text
  font.family: Theme.fontFamily
  font.pixelSize: Theme.fontSize
  verticalAlignment: Text.AlignVCenter
}
