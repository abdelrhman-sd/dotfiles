------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
local laptop = "eDP-1"
local external = "HDMI-A-1"

-- External monitor, main screen
hl.monitor({ output = external, mode = "preferred", position = "0x0", scale = 1 })

-- Laptop screen: off while the external is connected, on otherwise
local function sync_laptop()
	hl.monitor({
		output = laptop,
		mode = "preferred",
		position = "auto",
		scale = 1,
		disabled = hl.get_monitor(external) ~= nil,
	})
end

sync_laptop()
hl.on("hyprland.start", sync_laptop)
hl.on("monitor.added", sync_laptop)
hl.on("monitor.removed", sync_laptop)
