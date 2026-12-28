local wezterm = require("wezterm")

-- wezterm.gui is unavailable during early startup / mux evaluation,
-- so guard it and fall back gracefully instead of erroring
function appearance()
	if wezterm.gui then
		if wezterm.gui.get_appearance():find("Dark") then
			return "GruvboxDark"
		end
		return "GruvboxLight"
	end
	return "GruvboxDark"
end

return {
	font = wezterm.font("FiraCode"),
	font_size = 10,
	--front_end = "OpenGL",
	max_fps = 30,
	animation_fps = 30,
	cursor_blink_rate = 0,
	color_scheme = appearance(),
	use_fancy_tab_bar = false,
	scrollback_lines = 50000,
	window_background_opacity = 1.0,
	unix_domains = {
		{
			name = "unix",
		},
	},
	ssh_domains = { {
		name = "uranus",
		remote_address = "uranus",
	} },
	keys = {
		{
			key = "h",
			mods = "ALT",
			action = wezterm.action.ActivatePaneDirection("Left"),
		},
		{
			key = "l",
			mods = "ALT",
			action = wezterm.action.ActivatePaneDirection("Right"),
		},
		{
			key = "k",
			mods = "ALT",
			action = wezterm.action.ActivatePaneDirection("Up"),
		},
		{
			key = "j",
			mods = "ALT",
			action = wezterm.action.ActivatePaneDirection("Down"),
		},
		{
			key = "h",
			mods = "ALT|SHIFT",
			action = wezterm.action.SplitPane({
				direction = "Left",
				size = { Percent = 50 },
			}),
		},
		{
			key = "l",
			mods = "ALT|SHIFT",
			action = wezterm.action.SplitPane({
				direction = "Right",
				size = { Percent = 50 },
			}),
		},
		{
			key = "k",
			mods = "ALT|SHIFT",
			action = wezterm.action.SplitPane({
				direction = "Up",
				size = { Percent = 50 },
			}),
		},
		{
			key = "j",
			mods = "ALT|SHIFT",
			action = wezterm.action.SplitPane({
				direction = "Down",
				size = { Percent = 50 },
			}),
		},
		{ key = "g", mods = "ALT", action = wezterm.action.ShowLauncher },
		{ key = "t", mods = "ALT", action = wezterm.action.ShowTabNavigator },
		{
			key = "Enter",
			mods = "ALT",
			action = wezterm.action.SpawnTab("CurrentPaneDomain"),
		},
		{
			key = "1",
			mods = "ALT",
			action = wezterm.action.ActivateTab(0),
		},
		{
			key = "2",
			mods = "ALT",
			action = wezterm.action.ActivateTab(1),
		},
		{
			key = "3",
			mods = "ALT",
			action = wezterm.action.ActivateTab(2),
		},
		{
			key = "4",
			mods = "ALT",
			action = wezterm.action.ActivateTab(3),
		},
		{
			key = "5",
			mods = "ALT",
			action = wezterm.action.ActivateTab(4),
		},
		{
			key = "6",
			mods = "ALT",
			action = wezterm.action.ActivateTab(5),
		},
		{
			key = "7",
			mods = "ALT",
			action = wezterm.action.ActivateTab(6),
		},
		{
			key = "8",
			mods = "ALT",
			action = wezterm.action.ActivateTab(7),
		},
		{
			key = "9",
			mods = "ALT",
			action = wezterm.action.ActivateTab(8),
		},
		{
			key = "0",
			mods = "ALT",
			action = wezterm.action.ActivateTab(9),
		},
	},
	enable_kitty_graphics = true,
	audible_bell = "Disabled",
}
