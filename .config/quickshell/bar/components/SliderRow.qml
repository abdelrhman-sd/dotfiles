import QtQuick
import QtQuick.Layouts
import qs.theme

// Icon + slider + percentage.
RowLayout {
  id: row

  property string icon: ""
  property real value: 0
  property bool selected: false
  signal moved(real v)

  Layout.fillWidth: true
  spacing: 10

  Label {
    text: row.icon
    color: row.selected ? Theme.accent : Theme.textDim
    Layout.preferredWidth: 18
  }
  Slider {
    selected: row.selected
    value: row.value
    onMoved: v => row.moved(v)
  }
  Label {
    text: Math.round(row.value * 100) + "%"
    color: Theme.textDim
    Layout.preferredWidth: 36
    horizontalAlignment: Text.AlignRight
  }
}
