# Hardware compatibility and discovery

Baseline recorded December 1, 2026, on one Dell XPS 13 DX13260. Omarchy 4.5.0-3; kernel 7.2.15-4-omarchy. The system reports 7.34 GiB usable RAM and approximately 236 GiB root filesystem capacity.

## Discovery commands

```bash
cat /sys/class/dmi/id/product_name
omarchy-version
uname -r
hyprctl version
hyprctl devices
wpctl status
lsblk -o NAME,FSTYPE,TYPE,MOUNTPOINTS
ls -l /dev/tpm*
free -h
```

If needed, install `v4l-utils` through the normal package manager. Inspect output locally before sharing: full device dumps may expose personal data.

```bash
for dev in /dev/video*; do
    printf '\n=== %s ===\n' "$dev"
    v4l2-ctl --device="$dev" --list-formats-ext
done
```

## Observed devices

| Device | Evidence |
| --- | --- |
| RGB camera | `/dev/video0`: MJPG up to 1920×1080 at 30 fps; YUYV also available |
| Infrared camera candidate | `/dev/video2`: GREY 360×360 at 15 fps; matches expected IR format |
| Other video nodes | `/dev/video1` and `/dev/video3` had no enumerated capture formats |
| PipeWire | Four V4L2 devices, two camera sources |
| Audio | SOF SoundWire speaker and microphone exposed; playback and recording not separately qualified |
| Touchpad | `gxtp7863:00-27c6:0d4c-touchpad` (Goodix vendor ID 27c6) |
| Lid switch | Reported by Hyprland |
| TPM | `/dev/tpm0`, `/dev/tpmrm0` |
| Storage | LUKS-encrypted root backed by Btrfs; separate boot partition |

Camera numbers are not permanent identifiers. Choose the actual physical sources on your machine. The IR stream and emitter were not independently qualified in darkness.

## Experience and limits

The display, battery endurance and ordinary suspend/resume felt good in daily use. The keyboard, touchpad surface and chassis edges felt less refined than premium laptop hardware; software tuning improved touchpad interaction but not its physical feel. These are subjective impressions. There is no standardized battery, display, thermal or mechanical benchmark.

The complete installation process, firmware revisions, BIOS options and repeated resume test were not captured. This is therefore a post-installation field report, not an installer tutorial. Start with [Omarchy's official documentation](https://omarchy.org/) for installation and check the exact hardware configuration before assuming compatibility.
