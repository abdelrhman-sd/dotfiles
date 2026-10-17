import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.services

// One bar per monitor: workspaces + title on the left, clock in the middle,
// status pills on the right.
Variants {
  model: Quickshell.screens

  PanelWindow {
    required property var modelData
    screen: modelData

    visible: UiState.barVisible

    anchors {
      top: true
      left: true
      right: true
    }

    implicitHeight: Theme.barHeight
    color: Theme.bg

    // thin bottom border
    Rectangle {
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: 1
      color: Theme.border
    }

    // ===== left =====
    RowLayout {
      anchors.left: parent.left
      anchors.leftMargin: Theme.edgeMargin
      anchors.verticalCenter: parent.verticalCenter
      spacing: Theme.gap

      Workspaces {}
      ActiveWindow {}
    }

    // ===== center =====
    ClockPill {
      anchors.centerIn: parent
    }

    // ===== right =====
    RowLayout {
      anchors.right: parent.right
      anchors.rightMargin: Theme.edgeMargin
      anchors.verticalCenter: parent.verticalCenter
      spacing: Theme.gap

      StatsPill {}
      NetworkPill {}
      BluetoothPill {}
      VolumePill {}
      BatteryPill {}
    }
  }
}
