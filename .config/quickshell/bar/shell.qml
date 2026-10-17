import Quickshell
import Quickshell.Io
import qs.services
import qs.bar
import qs.panel

// Entry point. Everything else lives in:
//   theme/       colors, fonts, sizes, icons (edit Theme.qml to re-theme)
//   components/  small reusable widgets
//   services/    state + system integration (network, audio, brightness, ...)
//   bar/         the top bar and its pills
//   panel/       the control panel
Scope {
  Bar {}
  ControlPanel {}

  // qs ipc call panel toggle | open | close
  IpcHandler {
    target: "panel"
    function toggle(): void { UiState.panelOpen = !UiState.panelOpen }
    function open(): void { UiState.panelOpen = true }
    function close(): void { UiState.panelOpen = false }
  }

  // qs ipc call bar toggle | show | hide
  IpcHandler {
    target: "bar"
    function toggle(): void { UiState.barVisible = !UiState.barVisible }
    function show(): void { UiState.barVisible = true }
    function hide(): void { UiState.barVisible = false }
  }
}
