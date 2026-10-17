pragma Singleton

import Quickshell
import QtQuick

// Nerd Font glyphs, named once so widgets never contain raw codepoints.
Singleton {
  readonly property string calendar:   "\uf073"
  readonly property string cpu:        "\uf2db"
  readonly property string memory:     "\uEFC5"
  readonly property string wifi:       "\uf1eb"
  readonly property string ethernet:   "\uf0e8"
  readonly property string warning:    "\uf071"
  readonly property string bluetooth:  "\uf293"
  readonly property string volumeHigh: "\uf028"
  readonly property string volumeMute: "\uf026"
  readonly property string bolt:       "\uf0e7"
  readonly property string battery4:   "\uf240"   // full
  readonly property string battery3:   "\uf241"
  readonly property string battery2:   "\uf242"
  readonly property string battery1:   "\uf243"
  readonly property string battery0:   "\uf244"   // empty
  readonly property string sun:        "\uf185"
  readonly property string monitor:    "\uf108"
  readonly property string lock:       "\uf023"
  readonly property string check:      "\uf00c"
  readonly property string close:      "\uf00d"
}
