# Screenshot capture and media library

The missing feature was a visual library for browsing existing captures, rather than another capture utility. Omarchy's screenshot tools were paired with [Omaroll](https://github.com/btsouth/omaroll), a Qt-based media viewer.

## Preferred installation path

Use the normal Omarchy package repositories if the package is available in your configured channel. The [package maintainer](https://github.com/btsouth/pkgs) documents that availability depends on the channel. Check after a normal Omarchy system update; inspect the selected repository and version before installation. Do not switch channels or add third-party repositories merely to follow this report.

```bash
pacman -Ss omaroll
pacman -Si omaroll
```

If the expected official package is available, use the normal package installation process. This preferred route was not tested in the original session.

## Historical installation path (December 1, 2026)

The package was not found in the configured repositories at the time. The operator inspected an upstream installer and its public key, then added the maintainer's signed btsouth package repository. The installer enabled persistent system-level package trust and an Omarchy refresh hook. Signature validation passed; persistence after updates was not tested.

This is historical evidence, not an installation recipe. The installer and repository can change. Matching a fingerprint from an installer to a key from the same source does not independently establish trust. If you deliberately choose the optional third-party route, consult current upstream instructions, pin the reviewed source revision, independently verify the signing key and review the package/repository trust and rollback plan before making changes. Do not run an unreviewed remote script or bypass signature checks.

## Evidence

- Omaroll 1.20.1-1, extra/kimageformats 6.31.0-1.
- 19.81 MiB total download, 31.99 MiB additional installed space; SHA-256 and package signature validation passed.
- Existing library discovered automatically (exact root not recorded).
- `ps -C omaroll -o pid,comm,rss,%mem` showed 230024 KiB RSS (224.6 MiB), 2.9% RAM. Later snapshot: 225 MiB RSS and 0.0% sampled CPU.

Multi-selection, exports, large-library indexing and reopening images in the annotation tool still need explicit tests. Do not interpret one idle sample as peak resource usage.

## Maintenance

Use normal Omarchy updates. To remove the viewer, review the transaction with `sudo pacman -R omaroll`. Removing a third-party repository is a separate operation: check whether other packages use it, back up pacman configuration, remove the specific persistence hook and repository entry, and review key trust before removing it. Do not reset the full keyring or delete user media. See [upstream packages](https://github.com/btsouth/pkgs) for current instructions.
