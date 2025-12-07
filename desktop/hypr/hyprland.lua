-- This is an Hyprland Lua config file.
-- See wiki: https://wiki.hypr.land/configuring/
-- See example config: https://github.com/hyprwm/Hyprland/blob/main/example/hyprland.lua

-- 1. CONFIGURABLE OPTIONS {{{

-- Some default variables
local mainMod = "SUPER"
local capsLockMod = "CTRL + ALT + SUPER"
local terminal = os.getenv("TERMINAL") or "kitty"
local wobsock = os.getenv("XDG_RUNTIME_DIR") .. "/wob.sock"
local scriptsDir = "${HOME}/dotfiles/scripts/hyprland"
local directions = {
	up = { "up", "k", "w" },
	down = { "down", "j", "s" },
	left = { "left", "h", "a" },
	right = { "right", "l", "d" },
}

-- # ##############################################################################
-- # Core Config Options
-- # ##############################################################################

hl.config({
	debug = {
		-- Hyprland is full of bugs and we need to report them
		disable_logs = false,
	},
	general = {
		gaps_in = 5,
		gaps_out = 20,
		border_size = 2,
		col = {
			active_border = "rgba(348291ff)", -- base0A
			inactive_border = "rgba(616b76ff)", -- base02
		},
		layout = "master",
		resize_on_border = true,
	},
	decoration = {
		rounding = 10,
		-- drop_shadow = true
		shadow = {
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			new_optimizations = true,
			xray = true,
		},
	},
	input = {
		kb_layout = "us",
		-- disable window focus follows mouse movements as the mouse crosses window borders
		follow_mouse = 2,
		repeat_delay = 400,
		scroll_factor = 1.2,
		touchpad = {
			natural_scroll = true,
			clickfinger_behavior = true,
			scroll_factor = 0.7,
		},
	},
	cursor = {
		inactive_timeout = 3,
	},
	gestures = {
		-- Make the distance needed to swipe longer, similar to Macbooks
		workspace_swipe_distance = 400,
	},
	animations = {
		enabled = true,
	},
	misc = {
		force_default_wallpaper = 0, -- disable anime background
		middle_click_paste = false, -- disable middle click paste
	},
	-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
	dwindle = {
		-- Use hl.bind("SUPER + P", hl.dsp.window.pseudo())
		-- pseudotile = true # master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
		preserve_split = true, -- you probably want this
	},
	-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
	master = {
		mfact = 0.5,
		new_status = "inherit", -- Reduce distractions
		new_on_top = true,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- # ##############################################################################
-- # Look and Feel
-- # ##############################################################################

-- Default curves and animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

-- }}} 1. CONFIGURABLE OPTIONS

-- 2. NAVIGATION BINDINGS AND CONFIGS {{{
-- ##############################################################################
-- Window and Workspace Navigation
-- ##############################################################################
-- See https://wiki.hypr.land/configuring/core/binds/

-- ## Navigate // Relative Window // <> ↑ ↓ ← → ##  or k j h l
for direction, keys in pairs(directions) do
	for _, key in ipairs(keys) do
		hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
	end
end

-- ## Navigate // Workspaces 1-10 // <> 0..9 ##
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

-- ## Navigate // Relative Workspace // <Hyper> D F ##
hl.bind(capsLockMod .. " + d", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(capsLockMod .. " + f", hl.dsp.focus({ workspace = "m+1" }))

-- }}} 2. NAVIGATION BINDINGS AND CONFIGS

-- 3. WORKSPACE BINDINGS AND CONFIGS {{{
-- ###############################################################################
-- Window and Workspace Configuration
-- ###############################################################################
-- See https://wiki.hypr.land/configuring/core/binds/

-- ## Modify // Window Position // <><Shift> ↑ ↓ ← → ## or k j h l
for direction, keys in pairs(directions) do
	for _, key in ipairs(keys) do
		hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
	end
end

-- ## Modify // Move active window to workspace 1 - 10 // <><Shift> 0..9 ##
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- ## Modify // Move active window to workspace 1 - 10 // <><Shift> 0..9 ##
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- ## Modify // Containing Workspace // <><Ctrl><Shift> ↑ ↓ ← → ## or k j h l
for direction, keys in pairs(directions) do
	for _, key in ipairs(keys) do
		hl.bind(mainMod .. " + CTRL + SHIFT + " .. key, function()
			local w = hl.get_active_workspace()
			if not w then
				return
			end
			hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = direction }))
		end)
	end
end

-- }}} 3. WORKSPACE BINDINGS AND CONFIGS

-- 4. MORE BINDINGS {{{
-- ###############################################################################
-- More Bindings
-- ###############################################################################

-- Basic stuff
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("rofi -show drun"))
-- ## Session // Terminate App // <> q ##
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Uncomment after migrate to lua
-- bind = $mainMod, P, pseudo,      # only for dwindle
-- bind = $mainMod, E, togglesplit, # only for dwindle

-- ## Modify // Window Fullscreen Toggle // <> f ##
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
-- ## Modify // Window Floating Toggle // <><Shift> f ##
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen_state({ internal = 2, client = 0, action = "toggle" }))

-- ## Navigate // Toggle Workspace // <> Tab ## Alt-Tablike behaviour
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ monitor = "+1" }))
hl.bind(mainMod .. " + SHIFT + Tab", function()
	local w = hl.get_active_workspace()
	if not w then
		return
	end
	hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = "+1" }))
end)

-- ## Session // Terminate Hyprland // <Ctrl><Alt><Delete> ##
hl.bind("CTRL + ALT + Delete", hl.dsp.exit())

-- ## Modify // Add Master Layout // <> i ##
hl.bind(mainMod .. " + I", hl.dsp.layout("addmaster"))
-- ## Modify // Remove Master Layout // <><Shift> i ##
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("removemaster"))

hl.bind(mainMod .. " + G", hl.dsp.group.next())
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.group.toggle())

-- ## Group // Enter Group Mode // <> v ##
hl.bind(mainMod .. " + V", hl.dsp.submap("groups"))
hl.define_submap("groups", function()
	-- ## Group // Move Window // k j h l ##
	hl.bind("H", hl.dsp.window.move({ into_group = "l" }), { repeating = true })
	hl.bind("J", hl.dsp.window.move({ into_group = "d" }), { repeating = true })
	hl.bind("K", hl.dsp.window.move({ into_group = "u" }), { repeating = true })
	hl.bind("L", hl.dsp.window.move({ into_group = "r" }), { repeating = true })

	-- ## Group // Exit Group Mode // <Esc> ##
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- ## Resize // Enter Resize Mode // <> r ##
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	-- ## Resize // Resize Window // k j h l ##
	hl.bind("H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })

	-- ## Resize // Exit Resize Mode // <Esc> ##
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("notify-send hi '" .. wobsock .. "'"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("notify-send hi bye"))

-- -- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
-- hl.config({
--     dwindle = {
--         preserve_split = true, -- You probably want this
--     },
-- })
--
-- ## Modify // Set Dwindle Layout // <> y ##
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd('hyprctl keyword general:layout "dwindle"'))
-- ## Modify // Set Master Layout // <><Shift> y ##
hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd('hyprctl keyword general:layout "master"'))

-- Mouse related binds
-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Passthrough mode: Useful for VMs
hl.bind(mainMod .. " + CTRL + Alt_L", hl.dsp.submap("passthrough"))
hl.define_submap("passthrough", function()
	hl.bind(mainMod .. " + CTRL + Alt_L", hl.dsp.submap("reset"))
end)

hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on,", monitor = "eDP-1" }), { locked = true })
hl.bind("switch:on:Lid Switch", hl.dsp.dpms({ action = "off,", monitor = "eDP-1" }), { locked = true })

-- to recover from blank screen on wakeup, still figuring root cause
hl.bind(mainMod .. " + M", function()
	hl.timer(function()
		hl.dispatch(hl.dsp.dpms({ action = "toggle" }))
	end, { timeout = 500, type = "oneshot" })
end)
-- }}} 4. MORE BINDINGS

-- 5. SCRATCHPADS {{{
-- ###############################################################################
-- Scratchpads
-- ###############################################################################
-- For access to commonly used applications that require fast context switching

local appTerminal = "foot"
local appMessaging = "Telegram"
local appNotes = "obsidian"
local classMessaging = "org.telegram.desktop"
local classNotes = "obsidian"

-- ## Navigate // Scratchpad (Terminal) Toggle // <> <Backspace> ##
hl.bind(mainMod .. " + Backspace", hl.dsp.workspace.toggle_special("terminal"))
-- ## Modify // Move to Scratchpad (Terminal) // <><Shift> <Backspace> ##
hl.bind(mainMod .. " + SHIFT + Backspace", hl.dsp.window.move({ workspace = "special:terminal" }))
hl.workspace_rule({
	workspace = "special:terminal",
	gaps_out = 150,
	on_created_empty = appTerminal,
	persistent = false,
})

-- ## Navigate // Scratchpad (Messaging) Toggle // <Hyper> w ##
hl.bind(
	capsLockMod .. " + w",
	hl.dsp.exec_cmd(scriptsDir .. '/togglespecialworkspacev2.sh "messaging" ' .. classMessaging)
)
-- ## Modify // Move to Scratchpad (Messaging) // <Hyper><Shift> w ##
hl.bind(capsLockMod .. " + SHIFT + w", hl.dsp.window.move({ workspace = "special:messaging" }))
hl.workspace_rule({
	workspace = "special:messaging",
	gaps_out = 150,
	on_created_empty = appMessaging,
	persistent = false,
})

-- ## Navigate // Scratchpad (Notes) Toggle // <Hyper> e ##
hl.bind(capsLockMod .. " + e", hl.dsp.exec_cmd(scriptsDir .. '/togglespecialworkspacev2.sh "notes" ' .. classNotes))
-- ## Modify // Move to Scratchpad (Notes) // <Hyper><Shift> e ##
hl.bind(capsLockMod .. " + SHIFT + e", hl.dsp.window.move({ workspace = "special:notes" }))
hl.workspace_rule({
	workspace = "special:notes",
	gaps_out = 150,
	on_created_empty = appNotes,
	persistent = false,
})

-- }}} 5. SCRATCHPADS

-- 6. WINDOW RULES {{{
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- local suppressMaximizeRule = hl.window_rule({
--     -- Ignore maximize requests from all apps. You'll probably like this.
--     name  = "suppress-maximize-events",
--     match = { class = ".*" },
--
--     suppress_event = "maximize",
-- })
-- -- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	match = {
		fullscreen = 1,
	},
	border_color = "rgb(660066) rgb(880808)",
})

hl.window_rule({
	match = {
		class = "flameshot",
	},
	no_anim = true,
	float = true,
	move = "(0) (0)",
})

-- Sharing indicators for browsers
hl.window_rule({
	match = {
		title = "(.+ — Sharing Indicator)",
	},
	float = true,
	move = "((monitor_w*0.4)) (10)",
	pin = true,
})

hl.window_rule({
	match = {
		class = "file-roller",
	},
	float = true,
	size = "(monitor_w*0.5) (monitor_h*0.5)",
	center = true,
})

-- Firefox dialogs
hl.window_rule({
	match = {
		class = "firefox",
		title = "(Save As|File Upload)",
	},
	float = true,
	size = "(monitor_w*0.5) (monitor_h*0.5)",
	center = true,
})

hl.window_rule({
	match = {
		class = "showmethekey-gtk",
	},
	border_size = 0,
})

-- DEBUG class is thunar usually, but when opened with firefox, it is Thunar
hl.window_rule({
	match = {
		class = "[Tt]hunar",
		title = "((Confirm to|Rename) .+)",
	},
	float = true,
	stay_focused = true,
})

-- Zoom notifications that show up for a few seconds
hl.window_rule({
	match = {
		class = "zoom",
		title = "zoom",
	},
	float = true,
})

-- Stop telegram desktop from opening images in a full screen viewer
hl.window_rule({
	match = {
		class = "org.telegram.desktop",
		title = "Media viewer",
	},
	float = true,
	size = "(monitor_w*0.75) (monitor_h*0.75)",
})

--?
hl.window_rule({
	match = {
		class = "(.+telegram.+)",
		title = "(Save .+)",
	},
	float = true,
	stay_focused = true,
})

-- Inkscape
hl.window_rule({
	match = {
		class = "org.inkscape.Inkscape",
		title = "^(?!.+Inkscape$)",
	},
	float = true,
})

-- Smile (emoji picker)
hl.window_rule({
	match = {
		class = "it.mijorus.smile",
	},
	float = true,
})

hl.window_rule({ -- TODO: Remove
	match = {
		class = "chromium-browser",
	},
	workspace = "2",
})
-- }}} 6. WINDOW RULES

-- 7. MONITORS {{{
-- ###############################################################################
-- Monitors
-- ###############################################################################
-- See https://wiki.hypr.land/configuring/core/monitors/

local display1 = "DP-5"
local display2 = "DP-6"

-- -- Good extend setup
-- hl.monitor({
--     output = "eDP-1",
--     mode = "2560x1440@165",
--     position = "0x0",
--     scale = "1",
-- })
-- hl.monitor({
--     output = "eDP-1",
--     mode = "preferred",
--     position = "2560x0",
--     scale = "1",
-- })
-- hl.monitor({
--     output = "DP-3",
--     mode = "1920x1200",
--     position = "0x1440",
--     scale = "1",
-- })
--
-- -- Good mirror setup, only first one gets cursor
-- hl.monitor({
--     output = display1,
--     mode = "1920x1200@60",
--     position = "0x0",
--     scale = "1",
--     mirror = "$display2",
-- })
-- hl.monitor({
--     output = display2,
--     mode = "2560x1440@165",
--     position = "0x0",
--     scale = "1",
-- })
-- }}} 7. MONITORS

-- 8. AUTOSTARTED PROGRAMS {{{
-- ###############################################################################
-- Autostart Programs
-- ###############################################################################
-- See https://wiki.hypr.land/configuring/core/autostart/
--
hl.on("hyprland.start", function()
	hl.exec_cmd(terminal .. ' -e sh -c "fastfetch; zsh"')
	-- swhkd, the shortcut mapper
	-- For some reason this will not work if we do not redirect output
	hl.exec_cmd("swhks >/tmp/swhks.log 2>&1")
end)

hl.on("config.reloaded", function()
    hl.exec_cmd("clippers watch")
end)

-- }}} 8. AUTOSTARTED PROGRAMS
