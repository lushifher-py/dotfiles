local M = {}

-- the langdb syntax looks like this
-- <name> = { ls = "<lsname>", formatter = "<format>", "dap = <dap>",
-- ts = <bool> @this will determine if treesitter extractor should or
-- should not extract this
-- }
-- or <name> = true
-- if it's only true the db extractor functions only extract the name
-- for treesitter make sure that the language named here is supported in
-- the same name in nvim-lsp-cofig

M.langdb = {
	--coding languages go here
	c = { ls = "clangd" },
	cpp = { ls = "clangd" },
	lua = { ls = "lua_ls", formatter = "stylua" },
	bash = { ls = "bashls", formatter = "shfmt", linter = "shellcheck" },

	--build + helper languages go here
	make = true,
	luadoc = true,

	--git
	gitignore = true,
	git_config = true,
	diff = true,

	--config-scripts go here
	hyprlang = true,
	ini = true,
	json = { ls = "jsonls", formatter = "prettier" },
	jsonc = { ts = false, formatter = "prettier" },
	yaml = true,
	toml = { ls = "tombi" },
	yuck = true,
	xml = true,

	-- formatting languages go here
	css = { ls = "cssls", formatter = "prettier" },

	--markdowns
	markdown = true,
	markdown_inline = true,
}

--extracts entries for treesitter
function M.get_languages()
	local lang_list = {}
	for lang, val in pairs(M.langdb) do
		if type(val) == "boolean" and val == true then
			table.insert(lang_list, lang)
		elseif type(val) == "table" and val.ts ~= false then
			table.insert(lang_list, lang)
		end
	end
	return lang_list
end

--helper for mason extractor
local function add_tool(target_list, seen, field)
	if type(field) == "string" then
		if not seen[field] then
			seen[field] = true
			table.insert(target_list, field)
		end
	elseif type(field) == "table" then
		for _, item in pairs(field) do
			add_tool(target_list, seen, item)
		end
	end
end

-- ls extractor for mason-lsp
function M.get_lsp()
	local servers = {}
	local seen = {}

	for _, val in pairs(M.langdb) do
		if type(val) == "table" and val.ls then
			add_tool(servers, seen, val.ls)
		end
	end

	return servers
end

--mason-toolkit tool extractor
function M.get_tools()
	local tools = {}
	local seen = {}

	for _, val in pairs(M.langdb) do
		if type(val) == "table" then
			add_tool(tools, seen, val.formatter)
			add_tool(tools, seen, val.linter)
			add_tool(tools, seen, val.dap)
		end
	end

	return tools
end

-- formatter extractor
function M.get_formatters()
	local format = {}

	for lang, val in pairs(M.langdb) do
		if type(val) == "table" and val.formatter then
			if type(val.formatter) == "table" then
				format[lang] = val.formatter
			else
				format[lang] = { val.formatter }
			end
		end
	end

	return format
end

return M
