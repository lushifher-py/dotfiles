-- 3 finger gestures
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.gesture({
	fingers = 3,
	direction = "vertical",
	action = "fullscreen",
})

--4 fingers
hl.gesture({
	fingers = 4,
	direction = "horizontal",
	action = "special",
	arg = "magic",
})

hl.gesture({
	fingers = 4,
	direction = "vertical",
	action = "float",
})
