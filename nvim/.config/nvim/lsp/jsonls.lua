return {
	filetypes = { "json", "jsonc" },
	settings = {
		json = {
			validate = { enable = true },
			schemas = {
				{
					fileMatch = { "*.jsonc", "waybar/config" },
					schema = {
						allowTrailingCommas = true,
					},
				},
			},
		},
	},
}
