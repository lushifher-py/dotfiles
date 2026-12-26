require("everforest").setup({
	background = "hard",
	transparent_background_level = 2,
	ui_contrast = "high",
	on_highlights = function(hl, palette)
		hl.NormalFloat = { bg = palette.none }
		hl.FloatBorder = { fg = palette.grey1, bg = palette.none }
		hl.Pmenu = { bg = palette.none }
	end,
})

vim.cmd("colorscheme everforest")
