pragma Singleton

import Quickshell
import Quickshell.Io
import Quickshell.Bluetooth
import QtQuick
import qs.services

// Bluetooth state and actions (adapter via Quickshell, pairing via bluetoothctl).
Singleton {
  id: root

  readonly property var adapter: Bluetooth.defaultAdapter
  readonly property bool enabled: adapter?.enabled ?? false
  readonly property bool scanning: adapter?.discovering ?? false

  readonly property var connected: Bluetooth.devices.values.filter(d => d.connected)
  readonly property var paired: Bluetooth.devices.values.filter(d => d.paired || d.connected).slice(0, 5)
  readonly property var nearby: Bluetooth.devices.values.filter(d =>
    !d.paired && !d.connected && d.name
    && !/^([0-9A-F]{2}[-:]){5}[0-9A-F]{2}$/i.test(d.name)).slice(0, 5)

  property string status: ""           // transient message for the UI

  function toggle() { if (adapter) adapter.enabled = !adapter.enabled }
  function toggleScan() { if (adapter) adapter.discovering = !adapter.discovering }
  function stopScan() { if (adapter) adapter.discovering = false }

  function toggleConnection(dev) { dev.connected = !dev.connected }
  function forget(dev) { dev.forget() }

  // pair + trust + connect (works for just-works devices; PIN devices need bluetoothctl)
  function pair(dev) {
    status = "Pairing with " + dev.name + "…";
    pairProc.deviceName = dev.name;
    pairProc.command = ["sh", "-c",
      "m=\"$1\"; bluetoothctl pair \"$m\" && bluetoothctl trust \"$m\" && bluetoothctl connect \"$m\"",
      "sh", dev.address];
    pairProc.running = true;
    statusTimer.restart();
  }

  // stop scanning when the panel closes
  Connections {
    target: UiState
    function onPanelOpenChanged() {
      if (!UiState.panelOpen) root.stopScan();
    }
  }

  Process {
    id: pairProc
    property string deviceName: ""
    onExited: (exitCode, exitStatus) => {
      root.status = exitCode === 0 ? "Connected to " + deviceName
                                   : "Couldn't pair with " + deviceName + " (it may need a PIN)";
      statusTimer.restart();
    }
  }

  Timer {
    id: statusTimer
    interval: 7000
    onTriggered: root.status = ""
  }
}
