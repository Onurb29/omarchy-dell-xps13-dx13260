# Goodix touchpad tuning

The device appeared in `hyprctl devices` as `gxtp7863:00-27c6:0d4c-touchpad`. The discussed Dell Synaptics haptics helper was not installed; Goodix compatibility was not established. No driver or firmware changes were needed for the improvement described here.

## Proposed tuning example

The exact Hyprland version was not captured in the original session. Record `hyprctl version` and confirm the installed configuration syntax before applying changes. This is a proposed example linked to a subjective improvement, not a confirmed final runtime configuration.

Back up your current personal input file without overwriting an earlier baseline:

```bash
cp -a ~/.config/hypr/input.lua ~/.config/hypr/input.lua.$(date +%Y%m%d-%H%M%S).bak
code ~/.config/hypr/input.lua
```

Append the reviewed [example Lua block](../config/input.lua). Preserve keyboard settings, existing customizations and upstream Omarchy defaults.

| Setting | Proposed value | Purpose |
| --- | --- | --- |
| sensitivity | 0.25 | Increase pointer movement |
| accel_profile | adaptive | Variable acceleration |
| natural_scroll | true | Mac-style scrolling |
| clickfinger_behavior | true | Two-finger right-click |
| scroll_factor | 0.35 | Finer scrolling control |
| tap_to_click | true | Avoid physical press |
| tap_and_drag | true | Drag with a tap gesture |
| disable_while_typing | true | Reduce accidental input |

Sensitivity and acceleration are global overrides, not restricted to the touchpad. Adjust for an external mouse if needed. Three-finger drag and new gestures were not added, to avoid potential conflicts. Some values may already match the defaults.

```bash
hyprctl reload
hyprctl configerrors
hyprctl devices
```

Check pointer accuracy, scrolling, clicks, drag behavior, typing and workspace gestures. Change one variable at a time. To revert, remove only this added block or restore your inspected backup, then reload and check errors again.

## Result

The operator reported noticeably improved usability, but the physical feel still compared poorly with a premium glass trackpad. The exact post-change file and effective runtime configuration were not recaptured, so the example is the recommended baseline rather than an independently verified final snapshot. Reboot persistence and quantitative accuracy remain untested.

Reference: [Hyprland input variables](https://wiki.hypr.land/configuring/core/config-options/#touchpad).
