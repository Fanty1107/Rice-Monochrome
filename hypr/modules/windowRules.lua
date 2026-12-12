--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
hl.window_rule({ match = { class = "waypaper" }, float = true })
hl.window_rule({ match = { class = "dev.noctalia.luciole" },
    float = true,
    size = {980, 730},
    center = true,
})
--hl.window_rule({ match = { class = "Spotify" }, workspace = "special:spotify" })
hl.window_rule({ match = { initial_title = "Friends List"}, float = true})

hl.config({
	general = {
		allow_tearing = true,
	},
})
hl.window_rule({
	match = { class = "steam_app_.*" }, -- pega qualquer jogo rodando via Steam
	fullscreen = true,
	immediate = true, -- permite tearing nessa janela (menos latência)
	no_shadow = true, -- desliga sombra
	no_blur = true, -- desliga blur
	no_dim = true, -- desliga dimming quando não focada
	border_size = 0,
	rounding = 0, -- desliga bordas arredondadas
	no_anim = true, -- desliga animações da janela
})
hl.window_rule({
	match = { fullscreen = true },
	no_blur = true,
	no_shadow = true,
	no_anim = true,
	opacity = "1.0 override",
})
-- Noctalia Settings
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = { 1080, 920 },
})
hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})
hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})
