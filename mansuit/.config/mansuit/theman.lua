local home = os.getenv("HOME")
return {
	nvim = {
		dest = {
			palette = home .. "/.config/nvim/lua/themes/palettes",
			target = home .. "/.config/nvim/lua/themes/default.lua",
		},
		ext = "lua",
		proc = "nvim",
		signal = "USR1",
	},

	hypr = {
		dest = {
			palette = home .. "/.config/hypr/themes/palettes",
			target = home .. "/.config/hypr/themes/default.lua",
		},
		ext = "lua",
		tpl = "hypr.lua",
		cmd = "hyprctl reload",
	},
}
