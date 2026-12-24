return {
	dest = {
		palette = os.getenv("HOME") .. "/Pictures/wallpaper/default/pool",
		target = os.getenv("HOME") .. "/Pictures/wallpaper/default/default",
	},
	cmd = "awww img --transition-type wipe --transition-angle 45 --transition-fps 60 --transition-duration 1.0",
}
