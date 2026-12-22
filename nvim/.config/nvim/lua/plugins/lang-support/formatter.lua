return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>bf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "v" },
			desc = "Format buffer or selection",
		},
	},
	opts = {
		formatters_by_ft = require("config.langdb").get_formatters(),
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	},
}
