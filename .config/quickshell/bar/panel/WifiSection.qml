import QtQuick
import QtQuick.Layouts
import qs.theme
import qs.components
import qs.services

// Wi-Fi networks list + SSID/password form.
ColumnLayout {
  id: root

  property int base: 0     // keyboard-nav index of the first network row

  Layout.fillWidth: true
  spacing: 4
  visible: Network.wifiOn

  function openHidden() {
    UiState.pendingHidden = true;
    UiState.formOpen = true;
    formSsid.text = "";
    formPass.text = "";
    formSsid.focusInput();
  }

  function selectNetwork(n) {
    if (!n || n.inUse) return;
    if (n.secure && !n.saved) {
      // new secured network: ask for the password
      UiState.pendingHidden = false;
      UiState.formOpen = true;
      formSsid.text = n.ssid;
      formPass.text = "";
      formPass.focusInput();
    } else {
      UiState.formOpen = false;
      Network.connect(n.ssid, "", false, false);
    }
  }

  function submit() {
    if (formSsid.text !== "")
      Network.connect(formSsid.text, formPass.text, UiState.pendingHidden, true);
  }

  RowLayout {
    Layout.fillWidth: true

    Label {
      Layout.fillWidth: true
      text: "Wi-Fi networks"
      color: Theme.textMuted
      font.pixelSize: Theme.fontSizeSmall
    }
    Label {
      text: "Hidden network…"
      color: Theme.textDim
      font.pixelSize: Theme.fontSizeSmall
      MouseArea {
        anchors.fill: parent
        onClicked: root.openHidden()
      }
    }
  }

  Repeater {
    model: Network.networks

    ListRow {
      required property var modelData
      required property int index

      selected: UiState.navIndex === root.base + index
      text: modelData.ssid
      trailing: (modelData.secure ? Icons.lock + "  " : "")
              + (modelData.inUse ? Icons.check + "  " : "")
              + modelData.signal + "%"
      highlighted: modelData.inUse
      onClicked: root.selectNetwork(modelData)
    }
  }

  // SSID + password form
  ColumnLayout {
    Layout.fillWidth: true
    Layout.topMargin: 4
    spacing: 6
    visible: UiState.formOpen

    Field {
      id: formSsid
      placeholder: "Network name (SSID)"
      readOnly: !UiState.pendingHidden
      onAccepted: formPass.focusInput()
      onEscaped: UiState.formOpen = false
    }
    Field {
      id: formPass
      placeholder: "Password"
      password: true
      onAccepted: root.submit()
      onEscaped: UiState.formOpen = false
    }
    RowLayout {
      Layout.fillWidth: true
      spacing: 6

      Btn {
        text: "Cancel"
        onClicked: UiState.formOpen = false
      }
      Btn {
        text: "Connect"
        primary: true
        onClicked: root.submit()
      }
    }
  }

  Label {
    visible: Network.status !== ""
    Layout.fillWidth: true
    wrapMode: Text.WordWrap
    text: Network.status
    color: Theme.textDim
    font.pixelSize: Theme.fontSizeSmall
  }
}
