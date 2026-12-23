local M = {}

M.apps = {
	terminal = {
		main = "kitty",
		alt = "foot",
	},
	filemanager = {
		main = "dolphin",
	},
	browser = {
		main = "firefox",
	},
}

function M.get_main(name)
	if M.apps[name] then
		return M.apps[name].main
	end
end

function M.get_alt(name)
	if M.apps[name] then
		return M.apps[name].alt or M.apps[name].main
	end
end

return M
