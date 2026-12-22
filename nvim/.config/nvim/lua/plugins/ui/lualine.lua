return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	dependencies = {
		"nvim-mini/mini.icons",
	},
	opts = function()
		local pill = { left = "", right = "" }

		return {
			options = {
				theme = vim.g.theman_lua or "auto",
				globalstatus = true,
				component_separators = "",
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = { "lazy", "mason" },
				},
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							return str:sub(1, 1)
						end,
						separator = pill,
						right_padding = 2,
					},
				},
				lualine_b = {
					{
						"branch",
						icon = "",
						separator = { left = "" },
						padding = { left = 1, right = 1 },
					},
					{
						"diff",
						symbols = { added = "▲ ", modified = "◆ ", removed = "▼ " },
						separator = { right = "" },
						padding = { left = 0, right = 1 },
					},
				},
				lualine_c = {
					{
						"filename",
						path = 0, -- filename only
						symbols = {
							modified = " ●",
							readonly = " ",
							unnamed = "[No Name]",
						},
					},
				},
				lualine_x = {
					{
						"diagnostics",
						symbols = {
							error = " ",
							warn = " ",
							info = " ",
							hint = " ",
						},
					},
				},
				lualine_y = {
					{
						"filetype",
						separator = pill,
						padding = { left = 1, right = 1 },
					},
				},
				lualine_z = {
					{
						"location",
						separator = pill,
						left_padding = 2,
					},
				},
			},
		}
	end,
	config = function(_, opts)
		local ok, mini_icons = pcall(require, "mini.icons")
		if ok then
			mini_icons.mock_nvim_web_devicons()
		end

		require("lualine").setup(opts)

		-- TransparentLualine
		vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
	end,
}
