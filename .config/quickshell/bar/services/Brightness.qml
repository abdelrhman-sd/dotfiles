pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import qs.services

// Two independent brightness controls:
//   laptop   - built-in panel backlight via brightnessctl
//   ddc      - external monitor via ddcutil (DDC/CI, slow: ~1s per call)
Singleton {
  id: root

  // laptop backlight (0..1)
  property real laptop: 0.5
  property bool laptopAvailable: true

  // external monitor (0..1)
  property real ddc: 0.5
  property bool ddcAvailable: false
  property int ddcMax: 100
  property bool _ddcDirty: false

  // Pick a monitor if you have several DDC displays, e.g. ["--display", "2"]
  readonly property var ddcTarget: []

  function setLaptop(v) {
    laptop = Math.max(0.01, Math.min(1, v));   // never go fully black
    if (!laptopThrottle.running) laptopThrottle.start();
  }
  function adjustLaptop(dir) { setLaptop(laptop + dir * 0.05) }

  function setDdc(v) {
    ddc = Math.max(0, Math.min(1, v));
    ddcDebounce.restart();
  }
  function adjustDdc(dir) { setDdc(ddc + dir * 0.05) }

  function _applyDdc() {
    ddcSet.command = ["ddcutil"].concat(ddcTarget, [
      "setvcp", "10", String(Math.round(ddc * ddcMax)), "--noverify"]);
    ddcSet.running = true;
  }

  Component.onCompleted: ddcRead.running = true

  // refresh values whenever the panel opens
  Connections {
    target: UiState
    function onPanelOpenChanged() {
      if (UiState.panelOpen) ddcRead.running = true;
    }
  }

  // ---- laptop: read ----
  Process {
    id: laptopRead
    command: ["brightnessctl", "-m"]
    onExited: (exitCode, exitStatus) => root.laptopAvailable = exitCode === 0
    stdout: StdioCollector {
      onStreamFinished: {
        const f = text.trim().split(",");
        if (f.length >= 4 && !laptopThrottle.running)
          root.laptop = parseInt(f[3]) / 100;
      }
    }
  }

  Timer {
    interval: 3000
    running: UiState.panelOpen
    repeat: true
    triggeredOnStart: true
    onTriggered: laptopRead.running = true
  }

  // limits how often brightnessctl is spawned while dragging
  Timer {
    id: laptopThrottle
    interval: 50
    onTriggered: Quickshell.execDetached(["brightnessctl", "set", Math.round(root.laptop * 100) + "%"])
  }

  // ---- ddc: read (terse output: "VCP 10 C <current> <max>") ----
  Process {
    id: ddcRead
    command: ["ddcutil"].concat(root.ddcTarget, ["getvcp", "10", "-t"])
    stdout: StdioCollector {
      onStreamFinished: {
        const f = text.trim().split(/\s+/);
        if (f.length >= 5 && f[0] === "VCP") {
          const cur = parseInt(f[3]);
          const max = parseInt(f[4]);
          if (max > 0) {
            root.ddcMax = max;
            root.ddcAvailable = true;
            // don't fight the user while they are dragging
            if (!ddcDebounce.running && !ddcSet.running)
              root.ddc = cur / max;
          }
        }
      }
    }
  }

  // ---- ddc: write (debounced, no read-back) ----
  Process {
    id: ddcSet
    onExited: (exitCode, exitStatus) => {
      if (root._ddcDirty) {
        root._ddcDirty = false;
        root._applyDdc();
      }
    }
  }

  Timer {
    id: ddcDebounce
    interval: 350
    onTriggered: {
      if (ddcSet.running) root._ddcDirty = true;
      else root._applyDdc();
    }
  }
}
