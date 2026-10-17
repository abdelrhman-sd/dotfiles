pragma Singleton

import Quickshell
import QtQuick

// Shared UI state: what is open, where the keyboard cursor is.
Singleton {
  property bool barVisible: true
  property bool panelOpen: false

  property int navIndex: 0          // keyboard cursor inside the control panel
  property bool formOpen: false     // Wi-Fi password form
  property bool pendingHidden: false

  onPanelOpenChanged: {
    navIndex = 0;
    if (!panelOpen) formOpen = false;
  }

  function togglePanel() { panelOpen = !panelOpen }
}
