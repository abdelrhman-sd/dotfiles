pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

// Default output device: volume and mute.
Singleton {
  id: root

  readonly property var sink: Pipewire.defaultAudioSink
  readonly property var audio: sink?.audio
  readonly property real volume: audio?.volume ?? 0
  readonly property bool muted: audio?.muted ?? false

  function setVolume(v) {
    if (audio) audio.volume = Math.max(0, Math.min(1, v));
  }
  function adjust(dir) { setVolume(volume + dir * 0.05) }
  function toggleMute() { if (audio) audio.muted = !audio.muted }

  // keeps volume/mute properties live
  PwObjectTracker {
    objects: [root.sink]
  }
}
