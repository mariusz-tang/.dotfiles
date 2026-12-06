-- See https://wiki.hypr.land/configuring/core/autostart/

local autostarts = {
  "wl-clip-persist --clipboard regular",
  "awww-daemon --no-cache",
  "hypridle",
  "ashell",
  "ssh-agent -D -a ${SSH_AUTH_SOCK} -t 30m",
  "systemctl --user start hyprpolkitagent",
  "systemctl --user start foot-server.socket",
  "darkman run",
  "gammastep",
}

-- {% if SYSTEM.hostname == "thinkpad-mt" %}
--<yolk> table.insert(autostarts, "slack")
--<yolk> table.insert(autostarts, "teams-for-linux")
--<yolk> table.insert(autostarts, "zen-browser")
-- {% else %}
table.insert(autostarts, "webcord")
-- {% end %}

hl.on("hyprland.start", function()
  for _, command in ipairs(autostarts) do
    hl.exec_cmd(command)
  end
end)
