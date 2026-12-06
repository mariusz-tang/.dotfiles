-- Refer to https://wiki.hypr.land/configuring/core/config-options/

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 5,
    gaps_workspaces = 20,

    border_size = 0,

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
    allow_tearing = false,
  },

  decoration = {
    rounding = 10,
    rounding_power = 4,

    -- Change transparency of focused and unfocused windows
    active_opacity = 1.0,
    inactive_opacity = 0.7,

    shadow = { enabled = true },

    blur = {
      enabled = true,
      size = 3,
      passes = 4,
    },
    motion_blur = { enabled = true },
  },

  animations = {
    enabled = true,
  },
})
