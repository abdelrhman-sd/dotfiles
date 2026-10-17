import QtQuick
import qs.theme
import qs.components
import qs.services

// CPU and RAM usage.
Pill {
  Label { text: Icons.cpu; color: Theme.textSoft }
  Label { text: SystemStats.cpu + "%" }
  Label { text: Icons.memory; color: Theme.textSubtle }
  Label { text: SystemStats.mem + "%" }
}
