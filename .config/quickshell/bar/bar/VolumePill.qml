import QtQuick
import qs.theme
import qs.components
import qs.services

// Click = mute, scroll = adjust.
Pill {
  onClicked: Audio.toggleMute()
  onScrolled: dir => Audio.adjust(dir)

  Label {
    text: Audio.muted ? Icons.volumeMute : Icons.volumeHigh
    color: Audio.muted ? Theme.textFaint : Theme.text
  }
  Label {
    text: Math.round(Audio.volume * 100) + "%"
  }
}
