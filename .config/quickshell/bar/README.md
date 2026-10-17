# Quickshell config (Hyprland, monochrome)

Install:  copy this folder's contents to ~/.config/quickshell/  then run `qs`.
Needs a current Quickshell (uses `import qs.<dir>` module imports).

    shell.qml        entry point + IPC handlers
    theme/           Theme.qml (colors, fonts, sizes)  Icons.qml (Nerd Font glyphs)
    components/      Label, Pill, Slider, SliderRow, Tile, ListRow, Field, Btn
    services/        UiState, Clock, SystemStats, Audio, Network, Brightness, Bt
    bar/             Bar + one file per pill (Workspaces, ClockPill, StatsPill, ...)
    panel/           ControlPanel, WifiSection, BluetoothSection

Re-theme:   edit theme/Theme.qml only. No other file contains a color.
Add a pill: create bar/MyPill.qml (root: Pill {}), then add `MyPill {}` in bar/Bar.qml.
Add a service: create services/Foo.qml (`pragma Singleton`, root `Singleton {}`), use as `Foo.bar`.

IPC (bind these to keys):
    qs ipc call panel toggle|open|close
    qs ipc call bar toggle|show|hide
