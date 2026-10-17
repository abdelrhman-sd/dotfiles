import Quickshell.Services.UPower
import QtQuick
import qs.theme
import qs.components

// Hidden on machines without a battery.
Pill {
  id: bat

  readonly property var dev: UPower.displayDevice
  readonly property int pct: Math.round((dev?.percentage ?? 0) * 100)
  readonly property bool charging: dev?.state === UPowerDeviceState.Charging

  visible: dev?.isPresent ?? false

  Label {
    text: bat.charging ? Icons.bolt
        : bat.pct > 80 ? Icons.battery4
        : bat.pct > 60 ? Icons.battery3
        : bat.pct > 40 ? Icons.battery2
        : bat.pct > 15 ? Icons.battery1 : Icons.battery0
    color: bat.charging ? Theme.positive : (bat.pct <= 20 ? Theme.critical : Theme.textDim)
  }
  Label {
    text: bat.pct + "%"
  }
}
