---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Caps Lock also acts as SUPER through keyd

-- Apps
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(Terminal))
hl.bind(mainMod .. " + M", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(FileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(Menu))
hl.bind(mainMod .. " + D", hl.dsp.window.pseudo()) -- dwindle
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(Web))

-- Move focus with mainMod + h/j/k/l
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- workspace 10 is on key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Swap windows with mainMod + SHIFT + h/j/k/l
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Resize submap: mainMod + R, then h/j/k/l, Escape to leave
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	hl.bind("H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Screenshots
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind(mainMod .. " + SHIFT + F12", hl.dsp.exec_cmd("hyprshot -m output -m region"))

-- Toggle gaps (untested conversion of the old `hyprctl keyword` lines)
-- hl.bind(mainMod .. " + G", function()
-- 	hl.config({ general = { gaps_in = 0, gaps_out = 0 } })
-- end)
-- hl.bind(mainMod .. " + SHIFT + G", function()
-- 	hl.config({ general = { gaps_in = 7, gaps_out = 10 } })
-- end)

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))

-- Clipboard history
hl.bind(
	mainMod .. " + SHIFT + Y",
	hl.dsp.exec_cmd(
		[[cliphist list | rofi -dmenu -display-columns 2 -p "Clipboard" -theme /home/abdelrhman/.config/rofi/launchers/type-4/style-6.rasi | cliphist decode | wl-copy]]
	)
)

-- Waypaper
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/hyprquickpapaer"))

-- Select theme (custom script from your old setup)
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("select-theme"))

-- Record screen using wf-recorder (record-screen is a custom script)
hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd("record-screen"))
hl.bind(mainMod .. " + SHIFT + F11", hl.dsp.exec_cmd("pkill -INT wf-recorder"))

local saved = nil

hl.bind(mainMod .. " + G", function()
	if saved == nil then
		saved = {
			gaps_in = hl.get_config("general:gaps_in"),
			gaps_out = hl.get_config("general:gaps_out"),
			-- border_size = hl.get_config("general:border_size"),
			rounding = hl.get_config("decoration:rounding"),
		}
		hl.config({
			general = { gaps_in = 0, gaps_out = 0, border_size = 1 },
			decoration = { rounding = 0 },
		})
	else
		hl.config({
			general = {
				gaps_in = saved.gaps_in,
				gaps_out = saved.gaps_out,
				-- border_size = saved.border_size,
			},
			decoration = { rounding = saved.rounding },
		})
		saved = nil
	end
end)

-- QUICKSHELL BAR
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/bar/shell.qml ipc call panel toggle"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/bar/shell.qml ipc call bar toggle"))

-- SCREEN LOC-
hl.bind("CTRL + " .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + C", function()
	hl.config({ cursor = { hide_on_key_press = true } })
end)

hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "+1" }))
