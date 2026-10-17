-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --all")
	hl.exec_cmd(
		"killall xdg-desktop-portal xdg-desktop-portal-hyprland; /usr/libexec/xdg-desktop-portal-hyprland & sleep 2; /usr/libexec/xdg-desktop-portal &"
	)

	hl.exec_cmd("pipewire & hypridle & swww-daemon")

	hl.exec_cmd("wl-paste --type text   --watch cliphist store")
	hl.exec_cmd("wl-paste --type image  --watch cliphist store")
	hl.exec_cmd("wl-clip-persist --clipboard regular")

	hl.exec_cmd("rfkill unblock bluetooth")

	hl.exec_cmd("hyprctl setcursor Vanilla-DMZ-AA 24")
	hl.exec_cmd("qs -p ~/.config/quickshell/bar/shell.qml")
end)
