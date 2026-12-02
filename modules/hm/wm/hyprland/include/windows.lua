local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name           = "suppress-maximize-events",
	match          = { class = ".*" },

	suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name     = "fix-xwayland-drags",
	match    = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},

	no_focus = true,
})


hl.window_rule({
	name = "Pin steam to workspace 4",
	match = { class = "steam" },
	workspace = "4"
})

hl.window_rule({
	name = "Pin Discord to workspace 5",
	match = { class = "discord" },
	workspace = "5"
})

hl.window_rule({
	name = "Nofocus for notifications",
	match = {
		title = "notificationtoasts_7_desktop.* | mako"
	},

	no_focus = true,
})
