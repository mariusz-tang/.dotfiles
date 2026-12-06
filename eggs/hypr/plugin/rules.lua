require("plugin.monitors")

-- See https://wiki.hypr.land/configuring/core/rules/

-- {% if SYSTEM.hostname == "thinkpad-mt" %}
--<yolk> hl.window_rule({ match = { class = "^zen$" }, workspace = 2 })
--<yolk> hl.window_rule({ match = { class = "^slack$" }, workspace = 3 })
--<yolk> hl.window_rule({ match = { class = "^teams-for-linux$" }, workspace = 4 })
--<yolk> hl.window_rule({ match = { class = "^spotify|Spotify$" }, workspace = 6 })

--<yolk> hl.workspace_rule({ workspace = "1", monitor = MONITORS.secondary })
--<yolk> hl.workspace_rule({ workspace = "2", monitor = MONITORS.secondary })
--<yolk> hl.workspace_rule({ workspace = "3", monitor = MONITORS.primary })
--<yolk> hl.workspace_rule({ workspace = "4", monitor = MONITORS.secondary })
--<yolk> hl.workspace_rule({ workspace = "5", monitor = MONITORS.primary })
--<yolk> hl.workspace_rule({ workspace = "6", monitor = MONITORS.primary })
-- {% else %}
hl.window_rule({ match = { class = "^zen$" }, workspace = 2 })
hl.window_rule({ match = { class = "^webcord$" }, workspace = 3 })
hl.window_rule({ match = { class = "^spotify|Spotify$" }, workspace = 4 })
hl.window_rule({ match = { class = "^steam$" }, workspace = 5 })

hl.workspace_rule({ workspace = "1", monitor = MONITORS.primary })
hl.workspace_rule({ workspace = "2", monitor = MONITORS.primary })
hl.workspace_rule({ workspace = "3", monitor = MONITORS.secondary })
hl.workspace_rule({ workspace = "4", monitor = MONITORS.secondary })
hl.workspace_rule({ workspace = "5", monitor = MONITORS.secondary })
-- {% end%}

hl.window_rule({
  -- Ignore maximize requests from all apps.
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  -- Fix some dragging issues with XWayland.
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

-- Hyprland-run windowrule.
hl.window_rule({
  name = "move-hyprland-run",
  match = { class = "hyprland-run" },

  move = "20 monitor_h-120",
  float = true,
})
