# Screenshot capture and media library

The missing feature was a visual library for browsing existing captures, rather than another capture utility. Omarchy's screenshot tools were paired with [Omaroll](https://github.com/btsouth/omaroll), a Qt-based media viewer.

## Installation path used on December 1, 2026

`pacman -Ss omaroll` initially returned no package. The upstream signed repository was added instead of switching distribution channels. Check normal repository availability first on newer versions; adding a third-party repository expands the software trust boundary.

The historical commands were:

```bash
curl -fsSL https://pkgs.btso.dev/install.sh -o /tmp/btsouth-install.sh
less /tmp/btsouth-install.sh
curl -fsSL https://pkgs.btso.dev/btsouth.gpg -o /tmp/btsouth.gpg
gpg --show-keys --fingerprint /tmp/btsouth.gpg
```

Compare the fingerprint against a trusted independent upstream source before trusting it. The observed public fingerprint was `AA37 8A65 1D65 9C56 BE5D B17B 2F78 D0FE 524B B309`; it matched the installer's pin at the time, not a guarantee of current validity. Do not bypass signature verification. Review the current script before executing it, and proceed only if comfortable granting its repository system-level package trust.

```bash
bash /tmp/btsouth-install.sh omaroll
pacman -Qi omaroll
omaroll
```

The installer added a signed repository with `SigLevel = Required` and an Omarchy persistence hook. These mechanisms were reported installed; update persistence is not yet tested. Normal system updates are preferred over a partial Arch upgrade.

## Evidence

- Omaroll 1.20.1-1, extra/kimageformats 6.31.0-1.
- 19.81 MiB total download, 31.99 MiB additional installed space; SHA-256 and package signature validation passed.
- Existing library discovered automatically (exact root not recorded).
- `ps -C omaroll -o pid,comm,rss,%mem` showed 230024 KiB RSS (224.6 MiB), 2.9% RAM. Later snapshot: 225 MiB RSS and 0.0% sampled CPU.

Multi-selection, exports, large-library indexing and reopening images in the annotation tool still need explicit tests. Do not interpret one idle sample as peak resource usage.

## Maintenance

Use normal Omarchy updates. To remove the viewer, review the transaction with `sudo pacman -R omaroll`. Removing a third-party repository is a separate operation: check whether other packages use it, back up pacman configuration, remove the specific persistence hook and repository entry, and review key trust before removing it. Do not reset the full keyring or delete user media. See [upstream packages](https://github.com/btsouth/pkgs) for current instructions.
