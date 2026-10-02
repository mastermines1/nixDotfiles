-------------------
---- AUTOSTART ----
-------------------
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
	hl.exec_cmd(bar)
	hl.exec_cmd(notifier)
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd(terminal, { workspace = "1" })
	hl.exec_cmd("discord", { workspace = "5" })
	hl.exec_cmd("steam", { workspace = "4" })
	hl.exec_cmd("waterfox", { workspace = "2" })
	hl.exec_cmd("mpd-discord-rpc")
end)
