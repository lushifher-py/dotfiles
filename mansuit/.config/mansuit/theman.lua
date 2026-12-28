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

	rofi = {
		dest = {
			palette = home .. "/.config/rofi/colors/palettes",
			target = home .. "/.config/rofi/colors/default.rasi",
		},
		ext = "rasi",
		tpl = "rofi.rasi",
	},

	kitty = {
		dest = {
			palette = home .. "/.config/kitty/colors/palettes",
			target = home .. "/.config/kitty/colors/default.conf",
		},
		ext = "conf",
		tpl = "kitty.conf",
		proc = "kitty",
		signal = "USR1",
	},

	hyprlock = {
		dest = {
			palette = home .. "/.config/hypr/themes/lock-palettes",
			target = home .. "/.config/hypr/themes/lock-default.conf",
		},
		ext = "conf",
		tpl = "hyprlock.conf",
	},

	waybar = {
		dest = {
			palette = home .. "/.config/waybar/themes/palettes",
			target = home .. "/.config/waybar/themes/default.css",
		},
		ext = "css",
		tpl = "waybar-style.css",
		proc = "waybar",
		signal = "USR2",
	},

	zen = {
		dest = {
			palette = home .. "/.config/zen/9asfs6gu.Default (release)/chrome/themes/palettes",
			target = home .. "/.config/zen/9asfs6gu.Default (release)/chrome/themes/default.css",
		},
		ext = "css",
		tpl = "zen-colors.css",
	},

	ohmyposh = {
		dest = {
			palette = home .. "/.config/ohmyposh/themes",
			target = home .. "/.config/ohmyposh/defualt.toml",
		},
		ext = "toml",
		tpl = "ohmyposh.toml",
		cmd = "oh-my-posh enable reload",
	},
}
