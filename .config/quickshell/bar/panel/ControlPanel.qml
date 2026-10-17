import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components
import qs.services

// Control panel: toggles, sliders, Wi-Fi and Bluetooth. Shows on the focused monitor.
// Keyboard: see handleKey() below (also printed in the footer hint).
Variants {
  model: Quickshell.screens

  PanelWindow {
    id: panel

    required property var modelData
    screen: modelData

    visible: UiState.panelOpen
             && (Hyprland.focusedMonitor ? Hyprland.focusedMonitor.name === modelData.name : true)

    anchors {
      top: true
      right: true
    }
    margins {
      top: UiState.barVisible ? Theme.panelTopMargin : Theme.edgeMargin
      right: Theme.edgeMargin
    }

    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.keyboardFocus: panel.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    implicitWidth: Theme.panelWidth
    implicitHeight: col.implicitHeight + 32
    color: "transparent"

    // ---------------- keyboard navigation ----------------
    // item order: 0-2 toggles, laptop brightness, external brightness, volume,
    //             Wi-Fi networks, paired devices, nearby devices
    readonly property int blIdx: Brightness.laptopAvailable ? 3 : -1
    readonly property int ddcIdx: Brightness.ddcAvailable ? (Brightness.laptopAvailable ? 4 : 3) : -1
    readonly property int volIdx: 3 + (Brightness.laptopAvailable ? 1 : 0) + (Brightness.ddcAvailable ? 1 : 0)
    readonly property int netBase: volIdx + 1
    readonly property int wifiCount: Network.wifiOn ? Network.networks.length : 0
    readonly property int pairedBase: netBase + wifiCount
    readonly property int pairedCount: Bt.enabled ? Bt.paired.length : 0
    readonly property int nearbyBase: pairedBase + pairedCount
    readonly property int nearbyCount: Bt.enabled ? Bt.nearby.length : 0
    readonly property int total: nearbyBase + nearbyCount

    onVisibleChanged: if (visible) navRoot.forceActiveFocus()

    // give keys back to the panel when the password form closes
    Connections {
      target: UiState
      function onFormOpenChanged() {
        if (!UiState.formOpen) navRoot.forceActiveFocus();
      }
    }

    function move(d) {
      UiState.navIndex = Math.max(0, Math.min(total - 1, UiState.navIndex + d));
    }

    function adjust(dir) {
      const i = UiState.navIndex;
      if (i === blIdx) Brightness.adjustLaptop(dir);
      else if (i === ddcIdx) Brightness.adjustDdc(dir);
      else if (i === volIdx) Audio.adjust(dir);
    }

    function activate() {
      const i = UiState.navIndex;
      if (i === 0) Network.toggleWifi();
      else if (i === 1) Bt.toggle();
      else if (i === 2 || i === volIdx) Audio.toggleMute();
      else if (i >= netBase && i < pairedBase) wifi.selectNetwork(Network.networks[i - netBase]);
      else if (i >= pairedBase && i < nearbyBase) {
        const d = Bt.paired[i - pairedBase];
        if (d) Bt.toggleConnection(d);
      } else if (i >= nearbyBase && i < total) {
        const d = Bt.nearby[i - nearbyBase];
        if (d) Bt.pair(d);
      }
    }

    function forgetSelected() {
      const i = UiState.navIndex;
      if (i >= pairedBase && i < nearbyBase) {
        const d = Bt.paired[i - pairedBase];
        if (d) Bt.forget(d);
      }
    }

    function handleKey(e) {
      if (UiState.formOpen) return;   // typing in the Wi-Fi form
      const k = e.key;
      const idx = UiState.navIndex;
      const isSlider = idx === blIdx || idx === ddcIdx || idx === volIdx;
      let ok = true;

      if (k === Qt.Key_Escape || k === Qt.Key_Q) UiState.panelOpen = false;
      else if (k === Qt.Key_J || k === Qt.Key_Down || (k === Qt.Key_Tab && !(e.modifiers & Qt.ShiftModifier))) move(1);
      else if (k === Qt.Key_K || k === Qt.Key_Up || k === Qt.Key_Backtab) move(-1);
      else if (k === Qt.Key_H || k === Qt.Key_Left) { if (isSlider) adjust(-1); else if (idx < 3) move(-1); }
      else if (k === Qt.Key_L || k === Qt.Key_Right) { if (isSlider) adjust(1); else if (idx < 3) move(1); }
      else if (k === Qt.Key_Return || k === Qt.Key_Enter || k === Qt.Key_Space) activate();
      else if (k === Qt.Key_W) Network.toggleWifi();
      else if (k === Qt.Key_B) Bt.toggle();
      else if (k === Qt.Key_M) Audio.toggleMute();
      else if (k === Qt.Key_S) Bt.toggleScan();
      else if (k === Qt.Key_N) { if (Network.wifiOn) wifi.openHidden(); }
      else if (k === Qt.Key_X || k === Qt.Key_Delete) forgetSelected();
      else ok = false;

      e.accepted = ok;
    }

    // ---------------- layout ----------------
    Rectangle {
      id: navRoot
      focus: true
      Keys.onPressed: e => panel.handleKey(e)

      anchors.fill: parent
      radius: Theme.radiusPanel
      color: Theme.bg
      border.width: 1
      border.color: Theme.border

      ColumnLayout {
        id: col
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 16
        spacing: 14

        // header
        RowLayout {
          Layout.fillWidth: true

          Label {
            Layout.fillWidth: true
            text: "Control Center"
            font.bold: true
            font.pixelSize: Theme.fontSizeLarge
            color: Theme.textBright
          }
          Label {
            text: Icons.close
            color: Theme.textMuted
            MouseArea {
              anchors.fill: parent
              anchors.margins: -6
              onClicked: UiState.panelOpen = false
            }
          }
        }

        // toggles
        RowLayout {
          Layout.fillWidth: true
          spacing: Theme.gap

          Tile {
            icon: Icons.wifi
            title: "Wi-Fi"
            active: Network.wifiOn
            selected: UiState.navIndex === 0
            onClicked: Network.toggleWifi()
          }
          Tile {
            icon: Icons.bluetooth
            title: "Bluetooth"
            active: Bt.enabled
            selected: UiState.navIndex === 1
            onClicked: Bt.toggle()
          }
          Tile {
            icon: Audio.muted ? Icons.volumeMute : Icons.volumeHigh
            title: Audio.muted ? "Muted" : "Sound"
            active: !Audio.muted
            selected: UiState.navIndex === 2
            onClicked: Audio.toggleMute()
          }
        }

        // sliders
        SliderRow {
          visible: Brightness.laptopAvailable
          icon: Icons.sun
          value: Brightness.laptop
          selected: UiState.navIndex === panel.blIdx
          onMoved: v => Brightness.setLaptop(v)
        }
        SliderRow {
          visible: Brightness.ddcAvailable
          icon: Icons.monitor
          value: Brightness.ddc
          selected: UiState.navIndex === panel.ddcIdx
          onMoved: v => Brightness.setDdc(v)
        }
        SliderRow {
          icon: Icons.volumeHigh
          value: Audio.volume
          selected: UiState.navIndex === panel.volIdx
          onMoved: v => Audio.setVolume(v)
        }

        WifiSection {
          id: wifi
          base: panel.netBase
        }

        BluetoothSection {
          pairedBase: panel.pairedBase
          nearbyBase: panel.nearbyBase
        }

        Label {
          Layout.fillWidth: true
          Layout.topMargin: 2
          wrapMode: Text.WordWrap
          text: "j/k move · h/l adjust · enter select · w b m toggle · s scan · n hidden · esc close"
          color: Theme.textGhost
          font.pixelSize: Theme.fontSizeTiny
        }
      }
    }
  }
}
