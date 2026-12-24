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

	awww = {
		dest = {
			palette = home .. "/Pictures/wallpaper/palettes",
			target = home .. "/Pictures/wallpaper/default",
		},
		cmd = "awww img " .. home .. "/Pictures/wallpaper/default/default --transition-fps 60 --transition-type grow",
	},
}
