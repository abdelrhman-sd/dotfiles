pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import qs.services

// Wi-Fi / connection state via NetworkManager (nmcli).
Singleton {
  id: root

  property string netType: ""          // "wifi", "ethernet" or "" when offline
  property string netName: ""
  property bool wifiOn: true
  property var networks: []            // [{ssid, signal, inUse, secure, saved}]
  property string status: ""           // transient message for the UI

  // Connect to a network. isNew = not a saved profile (cleaned up on failure).
  function connect(ssid, password, hidden, isNew) {
    status = "Connecting to " + ssid + "…";
    const cmd = ["nmcli", "dev", "wifi", "connect", ssid];
    if (password) cmd.push("password", password);
    if (hidden) cmd.push("hidden", "yes");
    connectProc.ssid = ssid;
    connectProc.isNew = isNew;
    connectProc.command = cmd;
    connectProc.running = true;
    statusTimer.restart();
  }

  function toggleWifi() {
    Quickshell.execDetached(["nmcli", "radio", "wifi", wifiOn ? "off" : "on"]);
    wifiOn = !wifiOn;
    refreshSoon();
  }

  function refreshSoon() { refreshTimer.restart() }

  // ---- active connection ----
  Process {
    id: activeProc
    command: ["sh", "-c", "nmcli -t -f TYPE,STATE,CONNECTION dev | grep ':connected:' | head -1"]
    stdout: StdioCollector {
      onStreamFinished: {
        const parts = text.trim().split(":");
        root.netType = parts.length >= 3 ? parts[0] : "";
        root.netName = parts.length >= 3 ? parts.slice(2).join(":") : "";
      }
    }
  }

  // ---- Wi-Fi radio on/off ----
  Process {
    id: radioProc
    command: ["nmcli", "radio", "wifi"]
    stdout: StdioCollector {
      onStreamFinished: root.wifiOn = text.trim() === "enabled"
    }
  }

  // ---- visible networks + which are saved ----
  Process {
    id: listProc
    command: ["sh", "-c",
      "nmcli -t -f NAME connection show; echo '---'; " +
      "nmcli -t -f IN-USE,SIGNAL,SECURITY,SSID dev wifi list | sort -t: -k2 -nr"]
    stdout: StdioCollector {
      onStreamFinished: {
        const saved = [];
        const seen = {};
        const out = [];
        let inList = false;
        for (const line of text.trim().split("\n")) {
          if (line === "---") { inList = true; continue; }
          if (!line) continue;
          if (!inList) { saved.push(line); continue; }
          const p = line.split(":");
          if (p.length < 4) continue;
          const ssid = p.slice(3).join(":").replace(/\\:/g, ":");
          if (ssid === "" || seen[ssid]) continue;
          seen[ssid] = true;
          out.push({
            ssid: ssid,
            signal: parseInt(p[1]),
            inUse: p[0] === "*",
            secure: p[2] !== "" && p[2] !== "--",
            saved: saved.indexOf(ssid) >= 0
          });
        }
        root.networks = out.slice(0, 6);
      }
    }
  }

  // ---- nmcli dev wifi connect ... ----
  Process {
    id: connectProc
    property string ssid: ""
    property bool isNew: false
    onExited: (exitCode, exitStatus) => {
      if (exitCode === 0) {
        root.status = "Connected to " + ssid;
        UiState.formOpen = false;
      } else {
        root.status = isNew ? "Couldn't connect, check the password" : "Couldn't connect to " + ssid;
        // don't leave a broken profile behind for a brand-new network
        if (isNew) Quickshell.execDetached(["nmcli", "connection", "delete", "id", ssid]);
      }
      statusTimer.restart();
      root.refreshSoon();
    }
  }

  // ---- timers ----
  Timer {
    interval: 5000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      activeProc.running = true;
      radioProc.running = true;
    }
  }

  // network scans only while the panel is open
  Timer {
    interval: 6000
    running: UiState.panelOpen
    repeat: true
    triggeredOnStart: true
    onTriggered: listProc.running = true
  }

  Timer {
    id: refreshTimer
    interval: 1200
    onTriggered: {
      activeProc.running = true;
      radioProc.running = true;
      listProc.running = true;
    }
  }

  Timer {
    id: statusTimer
    interval: 7000
    onTriggered: root.status = ""
  }
}
