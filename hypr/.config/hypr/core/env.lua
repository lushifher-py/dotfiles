hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

--local path
hl.env("PATH", os.getenv("HOME") .. "/.local/bin:" .. (os.getenv("PATH") or ""))
-- TODO: add qt and gtk-3/4 variables for theman color configuring
-- TODO: configure GTK-3/4 apps in phase 4
