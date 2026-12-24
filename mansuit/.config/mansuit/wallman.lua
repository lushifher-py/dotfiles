return {
	dest = {
		palette = os.getenv("HOME") .. "/Pictures/wallpaper/default/pool",
		target = os.getenv("HOME") .. "/Pictures/wallpaper/default/default",
	},
	cmd = "awww img --transition-type grow --transition-pos 0.6,0.7 --transition-fps 60 ",
}
