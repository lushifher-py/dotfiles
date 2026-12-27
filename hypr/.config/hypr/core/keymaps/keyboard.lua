local apps = require("config.apps")
local mainMod = "SUPER"

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. "+ C", hl.dsp.window.close())

--==========================================================
--navigation mode
--==========================================================
hl.bind(mainMod .. "+ J", hl.dsp.submap("nav"))

hl.define_submap("nav", function()
	-- switch windows
	hl.bind("H", hl.dsp.focus({ direction = "left" }))
	hl.bind("J", hl.dsp.focus({ direction = "down" }))
	hl.bind("K", hl.dsp.focus({ direction = "up" }))
	hl.bind("L", hl.dsp.focus({ direction = "right" }))

	--window movement
	hl.bind("SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
	hl.bind("SHIFT + J", hl.dsp.window.swap({ direction = "down" }))
	hl.bind("SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
	hl.bind("SHIFT + L", hl.dsp.window.swap({ direction = "right" }))

	--switch workspace
	for i = 1, 10 do
		local key = i % 10
		hl.bind(tostring(key), hl.dsp.focus({ workspace = i }))
		hl.bind("SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	end

	--scratchpad
	hl.bind("Minus", hl.dsp.workspace.toggle_special("magic"))
	hl.bind("SHIFT + Minus", hl.dsp.window.move({ workspace = "special:magic" }))

	--window spefic tweaks
	hl.bind("F", hl.dsp.window.fullscreen())
	hl.bind("V", hl.dsp.window.float())
	hl.bind("P", hl.dsp.window.pseudo())
	hl.bind("X", hl.dsp.window.close())

	hl.bind("Space", hl.dsp.submap("reset"))
	hl.bind("Escape", hl.dsp.submap("reset"))
end)

--======================================================
--Launch mode
--======================================================
hl.bind(mainMod .. " + L", hl.dsp.submap("launch"))

local function launch_app(key, cmd)
	if not cmd then
		return
	end
	hl.bind(key, hl.dsp.exec_cmd(cmd))
end

hl.define_submap("launch", function()
	--terminals
	launch_app("T", apps.get_main("terminal"))
	launch_app("SHIFT + T", apps.get_alt("terminal"))

	--filemanager
	launch_app("E", apps.get_main("filemanager"))
	launch_app("SHIFT + E", apps.get_alt("filemanager"))

	--browser
	launch_app("B", apps.get_main("browser"))
	launch_app("SHIFT + E", apps.get_alt("browser"))

	hl.bind("Space", hl.dsp.submap("reset"))
	hl.bind("Escape", hl.dsp.submap("reset"))
end)

--================================================
--rofi mode
--===============================================
hl.bind(mainMod .. " + K", hl.dsp.submap("rofi"))

local function menu_launch(key, cmd)
	hl.bind(key, hl.dsp.exec_cmd(cmd))
	hl.bind(key, hl.dsp.submap("reset"))
end

hl.define_submap("rofi", function()
	menu_launch("K", "rofi -show drun")
	menu_launch("R", "rofi -show run")

	--mansuit
	menu_launch("T", "rofi-theman-menu")
	menu_launch("W", "rofi-wallman-menu")
end)

--======================================================
-- System mode
--======================================================
hl.bind(mainMod .. " + semicolon", hl.dsp.submap("system"))

local function sys_bind(key, dsp)
	hl.bind(key, function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(dsp)
	end)
end

hl.define_submap("system", function()
	sys_bind("L", hl.dsp.exec_cmd("loginctl lock-session"))
	sys_bind("R", hl.dsp.exec_cmd("hyprctl reload"))
	sys_bind("S", hl.dsp.exec_cmd("systemctl suspend"))
	sys_bind("SHIFT + R", hl.dsp.exec_cmd("systemctl reboot"))
	sys_bind("SHIFT + P", hl.dsp.exec_cmd("systemctl poweroff"))
	sys_bind("SHIFT + E", hl.dsp.exit())

	hl.bind("Space", hl.dsp.submap("reset"))
	hl.bind("Escape", hl.dsp.submap("reset"))
end)

--TODO: add rofi mode
--TODO: add capture mode
