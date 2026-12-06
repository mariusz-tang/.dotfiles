hl.config({
  -- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/
  dwindle = {
    force_split = 2, -- Always split to the right.
    preserve_split = true, -- You probably want this
  },
  layers = {
    allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
  },
  misc = {
    allow_session_lock_restore = true,
    force_default_wallpaper = 0,
    font_family = "FiraCode Nerd Font Mono",
  },
})
