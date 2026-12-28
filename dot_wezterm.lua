local wezterm = require("wezterm")

return {
	color_scheme = "Banana Blueberry",
	font = wezterm.font("MesloLGS Nerd Font Mono"),
	font_size = 14.0,
	line_height = 1.2,
	cell_width = 1.0,
	enable_tab_bar = true,
	hide_tab_bar_if_only_one_tab = true,
	tab_bar_at_bottom = true,
	-- background = {
	-- 	{
	-- 		source = { File = "/Users/ds/Pictures/Wezterm_Backgrounds/earth.jpg" },
	-- 		hsb = { brightness = 0.1, hue = 0.7, saturation = 0.5 },
	-- 		opacity = 1, -- transparency of just the image
	-- 		width = "Cover",
	-- 		height = "Cover",
	-- 	},
	-- },
	window_background_opacity = 0.95,
	text_background_opacity = 0.85,
	enable_scroll_bar = false,
	window_padding = {
		left = 10,
		right = 10,
		top = 10,
		bottom = 10,
	},
	window_decorations = "RESIZE", -- NONE | RESIZE | TITLE | INTEGRATED_BUTTONS
	window_background_gradient = {
		orientation = { Linear = { angle = -45.0 } },
		colors = {
			"#1e1e2e", -- start: base background
			"#24273a", -- middle: slightly lighter, same hue family
			"#1e1e2e", -- end: back to base, so the edges match
		},
		interpolation = "Basis",
		blend = "Oklab",
		noise = 64,
	},
	-- Mouse + Interaction
	mouse_bindings = {
		{
			event = { Up = { streak = 1, button = "Right" } },
			mods = "NONE",
			action = wezterm.action({
				PasteFrom = "Clipboard",
			}),
		},
	},

	-- 🎹 Keybindings
	keys = {
		-- Readline word movement (same as Option+B / Option+F)
		{ key = "h", mods = "CMD|CTRL", action = wezterm.action.SendString("\x1bb") },
		{ key = "l", mods = "CMD|CTRL", action = wezterm.action.SendString("\x1bf") },
	},

	-- -- Old keybindings (unused)
	-- keys = {
	-- 	-- Split panes
	-- 	{
	-- 		key = "'",
	-- 		mods = "CTRL",
	-- 		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	-- 	},
	-- 	{
	-- 		key = "%",
	-- 		mods = "CTRL",
	-- 		action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
	-- 	},
	-- 	-- Pane navigation
	-- 	{
	-- 		key = "h",
	-- 		mods = "CTRL|ALT",
	-- 		action = wezterm.action.ActivatePaneDirection("Left"),
	-- 	},
	-- 	{
	-- 		key = "l",
	-- 		mods = "CTRL|ALT",
	-- 		action = wezterm.action.ActivatePaneDirection("Right"),
	-- 	},
	-- 	{
	-- 		key = "k",
	-- 		mods = "CTRL|ALT",
	-- 		action = wezterm.action.ActivatePaneDirection("Up"),
	-- 	},
	-- 	{
	-- 		key = "j",
	-- 		mods = "CTRL|ALT",
	-- 		action = wezterm.action.ActivatePaneDirection("Down"),
	-- 	},
	-- 	-- Tab navigation
	-- 	{
	-- 		key = "t",
	-- 		mods = "CTRL|SHIFT",
	-- 		action = wezterm.action.SpawnTab("CurrentPaneDomain"),
	-- 	},
	-- 	{
	-- 		key = "w",
	-- 		mods = "CTRL|SHIFT",
	-- 		action = wezterm.action.CloseCurrentTab({ confirm = true }),
	-- 	},
	-- 	{
	-- 		key = "Tab",
	-- 		mods = "CTRL",
	-- 		action = wezterm.action.ActivateTabRelative(1),
	-- 	},
	-- 	{
	-- 		key = "Tab",
	-- 		mods = "CTRL|SHIFT",
	-- 		action = wezterm.action.ActivateTabRelative(-1),
	-- 	},
	-- },
	--
	-- 🧠 Behavior
	scrollback_lines = 10000,
	automatically_reload_config = true,
	check_for_updates = false,

	-- 🌍 WSL / Multiplexing / Launch configs
	default_prog = { "zsh", "-l" }, -- or bash/fish/pwsh
	-- default_domain = "WSL:Ubuntu",
	-- set_environment_variables = { TERM = "xterm-256color" },

	-- 🌈 Colors (optional override per scheme)
	colors = {
		cursor_bg = "white",
		cursor_border = "#FFCC00",
		cursor_fg = "#000000",
		selection_bg = "#44475a",
		selection_fg = "#ffffff",
	},

	-- 🔍 Misc
	warn_about_missing_glyphs = false,
}
