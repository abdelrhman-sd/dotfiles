import QtQuick
import qs.theme
import qs.components
import qs.services

Pill {
  Label {
    text: Icons.calendar
    color: Theme.textSubtle
  }
  Label {
    text: Qt.formatDateTime(Clock.now, "yyyy ddd d MMM")
    color: Theme.textDim
  }
  Label {
    text: Qt.formatDateTime(Clock.now, "h:mm AP")
    color: Theme.accent
    font.bold: true
  }
}
