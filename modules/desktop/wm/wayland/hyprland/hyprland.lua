local main_mod = "SUPER"
local terminal = "alacritty"
local file_manager = "nautilus"
local browser = "zen-beta"
local launcher = "fuzzel"

local smw = require("plugins.split-monitor-workspaces")
smw.setup({
    workspace_count = 5,
})

hl.config({
    general = {
        layout = "scrolling",
        gaps_in = 2,
        gaps_out = 4,
        border_size = 1,
    },
	decoration = {
		rounding = 4,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		blur = {
			enabled = false,
		},
	},
	xwayland = {
		force_zero_scaling = true,
	},
})

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar &")
end)

hl.bind(main_mod .. " + Q", hl.dsp.window.close())
hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(main_mod .. " + Shift + F", hl.dsp.window.float({ action = "toggle" }))

hl.bind(main_mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(main_mod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(file_manager))
hl.bind(main_mod .. " + O", hl.dsp.exec_cmd(launcher))
hl.bind(main_mod .. " + W", hl.dsp.exec_cmd(browser))

-- hl.bind(main_mod .. " + S", hl.dsp.layout("swapwithmaster"))
-- hl.bind(main_mod .. " + N", hl.dsp.layout("cyclenext"))
-- hl.bind(main_mod .. " + P", hl.dsp.layout("cycleprev"))
-- hl.bind(main_mod .. " + SHIFT + N", hl.dsp.layout("swapnext"))
-- hl.bind(main_mod .. " + SHIFT + P", hl.dsp.layout("swapprev"))

hl.bind(main_mod .. " + SHIFT + mouse_up", hl.dsp.layout("move -col"))
hl.bind(main_mod .. " + SHIFT + mouse_down", hl.dsp.layout("move +col"))

hl.bind(main_mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + J", hl.dsp.focus({ direction = "down" }))

hl.bind(main_mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(main_mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(main_mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(main_mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- might need one for -m window
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(main_mod .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m output"))

hl.monitor({ output = "DP-1", mode = "3440x1440@144.000", position = "1920x0", scale = 1, transform = 0 })
hl.monitor({ output = "DP-2", mode = "1920x1080@144.001", position = "0x0", scale = 1, transform = 0 })

local numer_of_workspaces = smw.get_amount_of_workspaces()

for i = 1, numer_of_workspaces do
	local n = tostring(i)
	hl.bind(main_mod .. " + " .. n, smw.workspace(n))
	hl.bind(main_mod .. " + Shift + " .. n, smw.move_to_workspace_silent(n))
end