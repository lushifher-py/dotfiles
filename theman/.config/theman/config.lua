local home = os.getenv("HOME")

return {
	themes = {
		"gruvbox",
		"tokyonight",
	},
	apps = {
		nvim = {
			palette = home .. "/.config/nvim/lua/themes/palettes",
			default = home .. "/.config/nvim/lua/themes/default.lua",
			ext = ".lua",
			process = "nvim",
			signal = "USR1",
		},
	},
}
