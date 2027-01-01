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
	},
	xwayland = {
		force_zero_scaling = true,
	},
	scrolling = {
		column_width = 0.5,
	},
})

hl.monitor({ output = "DP-1", mode = "3440x1440@144.00", position = "1920x0", scale = 1, transform = 0 })
hl.monitor({ output = "DP-2", mode = "1920x1080@144.00", position = "0x0", scale = 1, transform = 0 })

hl.on("hyprland.start", function()
	hl.exec_cmd("random-wallpaper &")
end)

hl.bind(main_mod .. " + Q", hl.dsp.window.close())
hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(main_mod .. " + Shift + F", hl.dsp.window.float({ action = "toggle" }))

hl.bind(main_mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(main_mod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(file_manager))
hl.bind(main_mod .. " + O", hl.dsp.exec_cmd(launcher))
hl.bind(main_mod .. " + W", hl.dsp.exec_cmd(browser))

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

hl.bind(main_mod .. " + X", hl.dsp.workspace.toggle_special("magic"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- might need one for -m window
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(main_mod .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m output"))
for i = 1, smw.get_amount_of_workspaces() do
	local n = tostring(i)
	hl.bind(main_mod .. " + " .. n, smw.workspace(n))
	hl.bind(main_mod .. " + Shift + " .. n, smw.move_to_workspace_silent(n))
end

hl.bind(main_mod .. " + TAB", hl.dsp.exec_cmd("window-switcher"))

-- hyprctl clients | grep -E "class"
local full_width = {
    "spotify",
    "discord",
    "zen-beta",
    "helium",
}

for i, class in ipairs(full_width) do
    hl.window_rule({
        name = "full_width_" .. i,
        match = { class = class },
        scrolling_width = 1.0,
    })
end

local app_monitors = {
    { class = "emacs",    monitor = "DP-1" },
    { class = "zen-beta", monitor = "DP-2" },
    { class = "helium",   monitor = "DP-2" },
	{ class = "spotify",  monitor = "DP-2" },
	{ class = "discord",  monitor = "DP-2" },
}

for i, app in ipairs(app_monitors) do
    hl.window_rule({
        name = "app_monitor_" .. i,
        match = { class = app.class },
        monitor = app.monitor,
    })
end
