-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
	output = "",
	mode = "1920x1080@75",
	position = "auto",
	scale = "1.0",
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "ghostty"
local fileManager = "dolphin"
--local menu = "hyprlauncher"
local browser = "firefox"
local ipc = "noctalia msg "

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

local function whichPackagesNotInstalled(programs)
	local uninstalled = {}
	for _, program in ipairs(programs) do
		local command = io.popen("command -v " .. program)
		local result = command:read("*a")
		command:close()
		local installed = not (not result or string.len(result) == 0)

		if not installed then
			table.insert(uninstalled, program)
		end
	end

	return uninstalled
end
local neededPackages = { "noctalia", "gsr-ui", "qbittorrent", "steam", "discord", "dolphin", "firefox", "ghostty" }

local uninstalled = whichPackagesNotInstalled(neededPackages)

hl.on("hyprland.start", function()
	if next(uninstalled) == nil then
		hl.exec_cmd("noctalia")
		hl.exec_cmd("gsr-ui")
		hl.exec_cmd("qbittorrent", {
			workspace = "9 silent",
		})

		hl.exec_cmd("discord", {
			workspace = "3 silent",
		})
		hl.exec_cmd("steam", {
			workspace = "4 silent",
		})
		hl.exec_cmd("firefox", {
			workspace = "2 silent",
		})
		hl.exec_cmd(terminal .. "")
	else
		local errorMessage =
			"WARNING! You did not read this config file properly before plopping it into your dotfiles. Congratulations on your lazyness!\nA bunch of keybinds WILL NOT work! \nThe porgrams you need to install are these: "
		errorMessage = errorMessage .. table.concat(uninstalled, ", ") .. ".\n"
		errorMessage = errorMessage .. "You can exit with CTRL + SHIFT + WIN + M."
		hl.exec_cmd([[hyprctl seterror "rgba(ff0000ff)" "]] .. errorMessage .. [["]])
	end
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Breeze_Light")
hl.env("HYPRCURSOR_THEME", "Breeze_Light")
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 7,

		border_size = 2,

		-- col = {
		-- active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
		-- inactive_border = "rgba(595959aa)",
		-- },

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 6,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 0.9,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			xray = false,
			size = 3,
			passes = 2,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Default curves and animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

local speedMod = 0.5
hl.animation({ leaf = "global", enabled = true, speed = speedMod * 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = speedMod * 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = speedMod * 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = speedMod * 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = speedMod * 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = speedMod * 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = speedMod * 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = speedMod * 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = speedMod * 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = speedMod * 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = speedMod * 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = speedMod * 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = speedMod * 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = speedMod * 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = speedMod * 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({
	leaf = "workspacesOut",
	enabled = true,
	speed = speedMod * 1.94,
	bezier = "almostLinear",
	style = "fade",
})
hl.animation({ leaf = "zoomFactor", enabled = true, speed = speedMod * 7, bezier = "quick" })

-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,

		-- When moving focus away from a fullscreen window, Hyprland by default focuses the next monitor. To move the tape instead,
		-- like niri, see https://wiki.hypr.land/configuring/layouts/scrolling-layout/#layout-handled-fullscreen
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
	},
})

----------------
---- LAYERS ----
----------------

hl.config({
	layers = {
		allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
	},
})

hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})

-- hl.layer_rule({
-- 	name = "noctalia-blur",
-- 	match = {
-- 		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
-- 	},
-- 	ignore_alpha = 0.5,
-- 	blur = true,
-- 	blur_popups = true,
-- })

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "ro",
		kb_variant = "sun_type6",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		repeat_rate = 35,
		repeat_delay = 500,

		follow_mouse = 1,

		sensitivity = -0.3, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(browser .. " --private-window"))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
closeWindowBind:set_enabled(true)
hl.bind(
	mainMod .. " + CTRL + SHIFT + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind("ALT + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
--PRIOR is PageUp.......
hl.bind(mainMod .. " + PRIOR", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Some custom noctalia binds
-- Core binds
hl.bind("ALT + Space", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd(ipc .. "settings-toggle"))
hl.bind("ALT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold reverse"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(ipc .. "panel-toggle session"))
-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Swap windows with SHIFT + arrow keys
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.swap({ direction = "d" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + arrows
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ workspace = "e-1" }))

-- Move window throught workspaces (1-9)
local function moveWindowWorkspace(direction)
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end
	local next = (ws.id + direction - 1) % 9 + 1
	hl.dispatch(hl.dsp.window.move({ workspace = next }))
end
hl.bind(mainMod .. " + SHIFT + CTRL + left", function()
	moveWindowWorkspace(-1)
end)
hl.bind(mainMod .. " + SHIFT + CTRL + right", function()
	moveWindowWorkspace(1)
end)
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + SHIFT + mouse:272", hl.dsp.window.resize(), { mouse = true }) --for laptop
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
-- Changed to noctalia versions
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(ipc .. "mic-mute"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"))

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Global Keybinds
hl.bind("KP_Multiply", hl.dsp.global("discord:discord-toggle-mute"))
--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Noctalia window rule
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = "monitor_w*0.5625 monitor_h*0.85",
})

hl.window_rule({
	name = "discord_on_3",
	match = { class = "^(discord)$" },
	workspace = "3 silent",
})

hl.window_rule({
	name = "steam_on_4",
	match = { class = "^(steam)$" },
	workspace = "4 silent",
})

hl.window_rule({
	name = "anime-team-launchers-float",
	float = true,
	match = { class = "moe[.]launcher[.].*" },
})
-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-----------------
---- PLUGINS ----
-----------------
-- Hyprspace
hl.config({
	plugin = {
		overview = {
			panelColor = "#1e1e2e",
			panelBorderColor = "#cba6f7",
			workspaceActiveBackground = "rgba(49, 50, 68, 0.8)",
			workspaceActiveBorder = "rgb(203, 166, 247)",
			onBottom = false,
			autoDrag = true,
			-- Add other overview settings here
		},
	},
})

hl.bind("SUPER + TAB", function()
	hl.plugin.overview.toggle()
end, { description = "Toggle Hyprspace overview" })
