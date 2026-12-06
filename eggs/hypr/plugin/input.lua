require("plugin.monitors")

hl.config({
  input = {
    kb_layout = "gb,pl",
    kb_variant = "",
    kb_model = "acer_laptop",
    kb_options = "ctrl:swapcaps,compose:menu,grp:shifts_toggle",
    kb_rules = "",

    follow_mouse = 1,
    accel_profile = "flat",

    touchpad = {
      natural_scroll = true,
    },

    tablet = {
      output = MONITORS.primary,
      active_area_position = { 58.5, 0 },
      active_area_size = { 38.4, 21.6 },
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})
