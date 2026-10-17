pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

// CPU and RAM usage in percent, refreshed every few seconds.
Singleton {
  id: root

  property int cpu: 0
  property int mem: 0

  property real _prevUsed: 0
  property real _prevTotal: 0

  Process {
    id: proc
    command: ["sh", "-c",
      "awk '/^cpu /{u=$2+$3+$4+$7+$8; print u, u+$5+$6}' /proc/stat; " +
      "free | awk '/Mem:/{printf \"%d\\n\", $3/$2*100}'"]
    stdout: StdioCollector {
      onStreamFinished: {
        const lines = text.trim().split("\n");
        if (lines.length < 2) return;
        const [used, total] = lines[0].split(" ").map(Number);
        if (root._prevTotal > 0)
          root.cpu = Math.round(100 * (used - root._prevUsed) / Math.max(1, total - root._prevTotal));
        root._prevUsed = used;
        root._prevTotal = total;
        root.mem = parseInt(lines[1]);
      }
    }
  }

  Timer {
    interval: 3000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: proc.running = true
  }
}
