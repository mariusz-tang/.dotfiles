-- See https://wiki.hypr.land/configuring/core/monitors/

-- {% if SYSTEM.hostname == "thinkpad-mt" %}
--<yolk> hl.monitor({
--<yolk> output = "",
--<yolk> mode = "preferred",
--<yolk> position = "auto-center-up",
--<yolk> scale = "auto",
--<yolk> })

--<yolk> hl.monitor({
--<yolk> output = "eDP-1",
--<yolk> scale = "1.2",
--<yolk> })

--<yolk> hl.monitor({
--<yolk> output = "HDMI-A-1",
--<yolk> position = "auto-right",
--<yolk> })

--<yolk> MONITORS = { primary = "eDP-1", secondary = "DP-2" }
-- {% else %}
hl.monitor({
  output = "",
  mode = "highrr",
  position = "auto",
  scale = "auto",
})

MONITORS = { primary = "eDP-1", secondary = "HDMI-A-1" }
-- {% end %}
