import QtQuick
import QtQuick.Layouts
import qs.theme

// Horizontal slider, value is 0..1. Emits moved(v) while dragging.
Item {
  id: sl

  property real value: 0
  property bool selected: false
  signal moved(real v)

  Layout.fillWidth: true
  implicitHeight: 22

  Rectangle {
    anchors.verticalCenter: parent.verticalCenter
    width: parent.width
    height: sl.selected ? 8 : 6
    radius: 4
    color: Theme.surfaceHigh

    Rectangle {
      width: parent.width * Math.max(0, Math.min(1, sl.value))
      height: parent.height
      radius: 4
      color: sl.selected ? Theme.accent : Theme.highlight
    }
  }

  MouseArea {
    anchors.fill: parent
    preventStealing: true
    function setFrom(x) { sl.moved(Math.max(0, Math.min(1, x / width))) }
    onPressed: e => setFrom(e.x)
    onPositionChanged: e => { if (pressed) setFrom(e.x) }
  }
}
