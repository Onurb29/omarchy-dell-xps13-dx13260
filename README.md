# Omarchy on the Dell XPS 13 DX13260

A practical, single-device field report: hardware compatibility, facial recognition, touchpad tuning and everyday Linux development on an 8 GB laptop.

**Tested baseline:** December 1, 2026 · Omarchy 4.5.0-3 · Linux 7.2.15-4-omarchy.

> This is an independent community guide, not an official Dell, Omarchy or Gaze support document. Results apply to one device and software baseline, not every configuration of the XPS 13. Check current upstream documentation before changing system or authentication settings.

## At a glance

| Finding | Result |
| --- | --- |
| Face recognition with Gaze 0.6.0 | 880 ms in one successful CPU-based recognition test |
| Lid-close and resume | Smooth in normal use, operator reported |
| Goodix touchpad | Noticeably improved after Hyprland tuning |
| Usable memory | 7.34 GiB |
| Available memory in one interactive workload | 2.60 GiB |
| Memory pressure | Recent averages rounded to zero in an earlier sample |
| ZRAM | 854.9 MiB of pages stored in 247.1 MiB including overhead |
| Screenshot gallery | Omaroll discovered existing media; approximately 225 MiB process RSS |

## Compatibility summary

| Component | Status | Notes |
| --- | --- | --- |
| Display | Working, reported | Positive subjective experience; brightness/HDR/color not benchmarked |
| Wi-Fi | Working, observed | Network-dependent certificate failure was resolved by changing networks |
| Internal audio | Detected | Playback/microphone quality not formally tested |
| RGB and infrared camera | Detected | V4L2 formats enumerated; normal face recognition successful; IR-only fallback not proven |
| Suspend/resume | Working, reported | No long-duration battery or repeated-cycle benchmark |
| Touchpad | Working, tuned | Goodix controller; physical feel remains a limitation |
| TPM and LUKS | Detected | Root on encrypted Btrfs; Gaze reported TPM-backed template encryption |
| Battery endurance | Positive, subjective | No timed discharge benchmark |
| Fingerprint reader, external displays, USB tethering | Not qualified | No claim of support or incompatibility |
| Complete disaster recovery | Not qualified | Local snapshot and external backup concepts only |

Read the [full hardware report](docs/hardware-compatibility.md) for evidence and limitations.

## Guides

- [Gaze face unlock](docs/facial-recognition.md): installation, camera selection, privilege separation, common errors, recovery.
- [Goodix touchpad tuning](docs/touchpad-tuning.md): reversible Lua override and physical limitations.
- [Performance baseline](docs/performance-baseline.md): memory pressure, ZRAM and repeatable diagnostics.
- [SSH agent and developer workflow](docs/ssh-agent.md): eliminate repeated GitHub passphrase prompts while retaining key encryption.
- [Screenshot workflow](docs/screenshot-workflow.md): capture and library management, optional signed package repository.
- [Recovery and outstanding checks](docs/recovery-and-testing.md): what has not yet been qualified.

Reusable, non-secret examples are in [config/](config/). They are excerpts for manual review, not an unattended installer.

## Community contributions

Reports for the same exact model are welcome. Include the model, Omarchy/kernel versions, relevant device IDs, reproducible steps, expected/actual behavior and whether the observation is verified or subjective. Redact serial numbers, usernames, network details, credentials and private logs. Avoid posting biometric templates or raw personal screenshots.

## Approach

Discover hardware → define desired behavior → make a scoped change → validate → document → retain a rollback path. Prefer measured user experience to speculation or optimization for its own sake. This report was prepared from documented operator observations with AI-assisted technical editing; no independent hardware certification is implied.
