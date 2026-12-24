hl.window_rule({
	--ignore maximize request
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- transparent kitty
hl.window_rule({
	name = "kitty-transparency",
	match = {
		class = "^(kitty)$",
	},
	opacity = "0.92 0.92 1.0 override",
})
