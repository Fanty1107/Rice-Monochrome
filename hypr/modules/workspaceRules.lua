-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
--hl.workspace_rule({ workspace = "special:spotify", monitor = "DVI-D-1", animation = "slide" })

hl.workspace_rule({ workspace = "1", persistent = true, monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "2", persistent = true, monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "3", persistent = true, monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4", persistent = true, monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", persistent = true, monitor = "HDMI-A-1" })

hl.workspace_rule({ workspace = "6", persistent = true, monitor = "DVI-D-1", default = true })
hl.workspace_rule({ workspace = "7", persistent = true, monitor = "DVI-D-1" })
hl.workspace_rule({ workspace = "8", persistent = true, monitor = "DVI-D-1" })
hl.workspace_rule({ workspace = "9", persistent = true, monitor = "DVI-D-1" })
