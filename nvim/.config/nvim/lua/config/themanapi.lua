local M = {}
local default_theme = vim.fn.stdpath("config") .. "/lua/themes/default.lua"

-- lualine reloader
function M.apply_lualine(custom_theme)
	local theme = custom_theme
	if not theme then
		package.loaded["lualine.themes.auto"] = nil
		theme = require("lualine.themes.auto")
	end

	for _, mode in pairs(theme) do
		if mode.c then
			mode.c.bg = "NONE"
		end
	end

	vim.g.theman_lualine = theme --for the first time nvim loads

	local ok, lualine = pcall(require, "lualine")
	if ok then
		local cfg = lualine.get_config()
		cfg.options.theme = theme
		lualine.setup(cfg)
	end

	vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
	vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
end

--reload the themefiles at theman reload signal
function M.reload()
	if vim.uv.fs_stat(default_theme) then
		vim.g.theman_lualine = nil -- to reset any previous palette's custom override
		dofile(default_theme)
		M.apply_lualine(vim.g.theman_lualine)
	else
		vim.notify("theman: the defualt file not found", vim.log.levels.WARN)
	end
end

-- catches the theman relaod signal
function M.themeload()
	M.reload()

	vim.api.nvim_create_autocmd("Signal", {
		pattern = "SIGUSR1",
		group = vim.api.nvim_create_augroup("ThemeReload", { clear = true }),
		callback = function()
			vim.schedule(M.reload)
		end,
	})
end

return M
