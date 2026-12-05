# Recovery and next qualification tests

## Recovery approach (proposed, not tested)

The observed installation uses LUKS and Btrfs. Local snapshots may help recover from failed updates but are not an independent backup against SSD failure. Inspect what the existing configuration covers, particularly separate home and boot storage.

```bash
sudo snapper list-configs
sudo btrfs subvolume list /
findmnt -T /home
findmnt -T /var/lib/gaze
```

Before changing boot, authentication or driver settings, establish a recovery path and back up relevant configuration. A separate encrypted file backup and tested restoration are recommended. A whole-disk recovery image is a different recovery method; encrypted partitions may need more space than visible used files suggest. No recovery tool or backup destination has been deployed or qualified in this public report.

## Outstanding validation

- [ ] Repeated suspend/resume and timed battery discharge under a documented workload.
- [ ] Explicit playback and microphone tests.
- [ ] Qualify exact-version screen-only Gaze installation with known-good local recovery, baseline stock-locker password fallback, sudo and Polkit password prompts; recheck all paths after integration, including plugin password fallback with face recognition unavailable.
- [ ] IR fallback in darkness, emitter behavior and spoof rejection.
- [ ] Gaze, stock-locker recovery and privileged PAM state after package updates and reboot.
- [ ] Confirm final touchpad settings and clean compositor configuration diagnostics.
- [ ] External mouse/trackpad, USB tethering and external display compatibility.
- [ ] SSH agent behavior after a fresh login and reboot.
- [ ] Screenshot gallery multi-selection, indexing and update persistence.
- [ ] Restore a file from an independent backup and exercise system recovery in a safe environment.

Please do not treat unchecked items as failures. They identify what the source observations do not establish. Report new evidence with exact versions and a reproducible procedure.
