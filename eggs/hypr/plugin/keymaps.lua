require("plugin.monitors")

hl.config({
  binds = {
    workspace_back_and_forth = 1,
  },
})

local mod_key = "SUPER"

local function mod(keys)
  return mod_key .. " + " .. keys
end

hl.bind(mod("C"), hl.dsp.window.close())
hl.bind(mod("SHIFT + SPACE"), hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod("F"), hl.dsp.window.fullscreen())

hl.bind(mod("O"), hl.dsp.exec_cmd("app-launcher"))
hl.bind(mod("U"), hl.dsp.exec_cmd("utilities"))
hl.bind(mod("return"), hl.dsp.exec_cmd("common-apps"))
hl.bind(mod("slash"), hl.dsp.exec_cmd("power-menu"))

-- Save screenshot and copy to clipboard.
hl.bind("print", hl.dsp.exec_cmd("screenshot"))
-- Save screenshot, copy to clipboard, AND open in swappy.
hl.bind(mod("print"), hl.dsp.exec_cmd("screenshot; wl-paste | swappy -f -"))
-- Additional binds for keyboards without a printscreen key.
hl.bind(mod("P"), hl.dsp.exec_cmd("screenshot"))
hl.bind(mod("SHIFT + P"), hl.dsp.exec_cmd("screenshot; wl-paste | swappy -f -"))

-- Move focus and windows with mainMod + H/J/K/L.
hl.bind(mod("H"), hl.dsp.focus({ direction = "left" }))
hl.bind(mod("J"), hl.dsp.focus({ direction = "down" }))
hl.bind(mod("K"), hl.dsp.focus({ direction = "up" }))
hl.bind(mod("L"), hl.dsp.focus({ direction = "right" }))
hl.bind(mod("SHIFT + H"), hl.dsp.window.move({ direction = "left" }))
hl.bind(mod("SHIFT + J"), hl.dsp.window.move({ direction = "down" }))
hl.bind(mod("SHIFT + K"), hl.dsp.window.move({ direction = "up" }))
hl.bind(mod("SHIFT + L"), hl.dsp.window.move({ direction = "right" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mod("") .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mod("SHIFT + ") .. key, hl.dsp.window.move({ workspace = i }))
end
-- Special keybinds for workspace 5 to make it easier to reach with one hand.
hl.bind(mod("GRAVE"), hl.dsp.focus({ workspace = 5 }))
hl.bind(mod("SHIFT + GRAVE"), hl.dsp.window.move({ workspace = 5 }))

-- Move workspace to other monitor.
hl.bind(mod("SHIFT + N"), function()
  if hl.get_active_workspace().monitor.name == MONITORS.primary then
    hl.dispatch(hl.dsp.workspace.move({ monitor = MONITORS.secondary }))
  else
    hl.dispatch(hl.dsp.workspace.move({ monitor = MONITORS.primary }))
  end
end)

-- Swap positions and assignments for workspaces 2 (browser) and 3 (discord/slack).
-- {% if SYSTEM.hostname == "thinkpad-mt" %}
--<yolk> local workspacesSwapped = true
-- {% else %}
local workspacesSwapped = false
-- {% end %}
hl.bind(mod("N"), function()
  local monitorA = MONITORS.secondary
  local monitorB = MONITORS.primary
  if workspacesSwapped then
    monitorA = MONITORS.primary
    monitorB = MONITORS.secondary
  end
  workspacesSwapped = not workspacesSwapped

  -- Switch workspace assignments.
  hl.workspace_rule({ workspace = "2", monitor = monitorA })
  hl.workspace_rule({ workspace = "3", monitor = monitorB })

  -- Switch workspace positions and focus the previously focused workspace.
  local activeWorkspace = hl.get_active_workspace().name

  -- Avoid unwanted interactions with the `workspace_back_and_forth` setting.
  if activeWorkspace ~= "2" then
    hl.dispatch(hl.dsp.focus({ workspace = "2" }))
  end
  hl.dispatch(hl.dsp.workspace.move({ workspace = "2", monitor = monitorA }))

  hl.dispatch(hl.dsp.focus({ workspace = "3" }))
  hl.dispatch(hl.dsp.workspace.move({ workspace = "3", monitor = monitorB }))

  -- Avoid unwanted interactions with the `workspace_back_and_forth` setting.
  if activeWorkspace ~= "3" then
    hl.dispatch(hl.dsp.focus({ workspace = activeWorkspace }))
  end
end)

-- Move/resize windows with mainMod + LMB/RMB and dragging.
hl.bind(mod("mouse:272"), hl.dsp.window.drag(), { mouse = true })
hl.bind(mod("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Media keys.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("ashell msg volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("ashell msg volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("ashell msg volume-toggle-mute"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("ashell msg brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("ashell msg brightness-down"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Toggle expensive effects to save on battery power.
hl.bind("SUPER + F1", function()
  local game_mode = (hl.get_config("animations.enabled") == false)

  if game_mode then
    hl.exec_cmd("hyprctl reload")
    return
  end

  hl.config({
    general = {
      gaps_in = 0,
      gaps_out = 0, -- Disable gaps
      border_size = 0,
    },

    animations = {
      enabled = false, -- Disable animations
    },

    -- Disable blur, shadow and window rounding
    decoration = {
      shadow = { enabled = false },
      blur = { enabled = false },
      rounding = 0,
    },
  })
end)
