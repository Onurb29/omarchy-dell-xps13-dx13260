-- Example personal override for Omarchy 4.5.0-3.
-- Append to ~/.config/hypr/input.lua after reviewing existing settings.
-- Sensitivity and acceleration also affect external pointing devices.
hl.config({
  input = {
    sensitivity = 0.25,
    accel_profile = "adaptive",
    touchpad = {
      natural_scroll = true,
      clickfinger_behavior = true,
      scroll_factor = 0.35,
      tap_to_click = true,
      tap_and_drag = true,
      disable_while_typing = true,
    },
  },
})
