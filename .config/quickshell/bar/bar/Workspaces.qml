import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components

// Workspace dots: focused = wide white pill, occupied = grey, empty = dark.
Pill {
  RowLayout {
    spacing: 6

    Repeater {
      model: Theme.workspaceCount

      Rectangle {
        id: dot

        required property int index
        readonly property int wsId: index + 1
        readonly property bool focused: Hyprland.focusedWorkspace?.id === wsId
        readonly property bool occupied: Hyprland.workspaces.values.some(w => w.id === wsId)

        Layout.preferredWidth: focused ? 26 : 10
        Layout.preferredHeight: 10
        radius: 2
        color: focused ? Theme.accent : (occupied ? Theme.textSubtle : Theme.inactive)

        Behavior on Layout.preferredWidth {
          NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
        }
        Behavior on color {
          ColorAnimation { duration: 200 }
        }

        MouseArea {
          anchors.fill: parent
          onClicked: Hyprland.dispatch("workspace " + dot.wsId)
        }
      }
    }
  }
}
