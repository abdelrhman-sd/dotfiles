import QtQuick
import QtQuick.Layouts
import qs.theme

// Rounded container that lays its children out in a row.
// Emits clicked() and scrolled(dir) so any pill can be interactive.
Rectangle {
  id: pill

  default property alias content: row.data
  signal clicked()
  signal scrolled(int dir)

  implicitHeight: Theme.pillHeight
  implicitWidth: row.implicitWidth + 24
  radius: Theme.radius
  color: Theme.surface
  border.width: 1
  border.color: Theme.border

  RowLayout {
    id: row
    anchors.centerIn: parent
    spacing: Theme.gap
  }

  MouseArea {
    anchors.fill: parent
    onClicked: pill.clicked()
    onWheel: e => pill.scrolled(e.angleDelta.y > 0 ? 1 : -1)
  }
}
