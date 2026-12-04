# Facial recognition using Gaze

**Observed:** Gaze 0.6.0-1 on Omarchy 4.5.0-3. A single recognition test completed in 880 ms; the command took 903 ms wall time. Normal lid-close/resume experience was smooth. CPU inference was sufficient for the tested workload.

## Security boundary

Use face recognition for screen unlock only. Preserve disk encryption and password-based privileged authentication. The reported default medium security level, RGB liveness check and TPM-backed template encryption are not equivalent to a certified Windows Hello or Face ID implementation. IR-specific liveness and the emitter were disabled; spoof resistance, darkness and password fallback are not yet independently qualified.

Gaze reported AES-256-GCM under a TPM-sealed key, but warned that its sealing lacked a PCR policy. An attacker with root access on an unlocked system may recover secrets. Verify the backing storage for `/var/lib/gaze` is encrypted and do not enroll keyring passwords as part of this guide. Never publish biometric data.

## Install and diagnose

Review package sources, AUR build scripts and current upstream instructions first. On the recorded baseline:

```bash
yay -S --needed gaze-bin gaze-gui-bin gaze-omarchy-bin
sudo systemctl enable --now gazed
systemctl is-active gazed
gaze doctor
```

If startup fails and restarts repeatedly:

```bash
sudo systemctl stop gazed
sudo journalctl -u gazed -b --no-pager -n 80
systemctl cat gazed.service
```

Observed error: `invalid peer certificate: UnknownIssuer` while downloading the anti-spoofing ONNX model from Hugging Face. Switching to a trusted working internet connection and restarting resolved the error. The specific cause of certificate failure was not established. Never disable TLS verification to fix it.

```bash
sudo systemctl restart gazed
systemctl is-active gazed
```

An ONNX runtime compatibility warning was present, but inference subsequently worked. No runtime replacement was needed.

## Preserve privileged password authentication

**Important:** the recorded AUR installation added `pam_gaze.so` to sudo and Polkit. Recheck current packaging before proceeding. Inspect the authentication files and consult [Gaze PAM documentation](https://gaze.gundulabs.com/guide/pam). Changes to PAM can lock you out. Maintain a recovery root shell and a second terminal; do not close the root shell until password-based sudo is verified.

```bash
grep -Rns 'pam_gaze' /etc/pam.d/
```

If the extra entries are present and you want screen unlock only, create uniquely named backups of `/etc/pam.d/sudo` and `/etc/pam.d/polkit-1` as root, keep their ownership/mode, and remove only the Gaze entries from those two files. An opt-out marker at `/etc/gaze/pam.optout` was created during setup; its effectiveness after updates was not tested. Verify the current package's opt-out mechanism before applying it. Do not remove the dedicated Omarchy PAM service.

In a second normal-user terminal, test `sudo -k` then `sudo -v`. Confirm password authentication before leaving the recovery shell. If unsuccessful, restore the inspected backups from the root shell. Those backups may include biometric PAM entries and are not the intended final policy.

## Cameras and enrollment

1. Run `gaze config` and select physical RGB and IR camera sources. Both may display the same webcam name. The recorded configuration used PipeWire target-object identifiers ending in `1.0` and `1.2`; identify your own sources rather than hardcoding them.
2. Use Medium security initially. Keep liveness and template encryption enabled. Decide whether to require lock-screen confirmation; the recorded choice was no. Elevation confirmation is not a substitute for removing Gaze from privileged PAM stacks.
3. Choose **Review and save**. Inspect `gaze config --show` to confirm both sources persisted. An empty IR field means it was not configured.
4. Use `gaze-gui` for enrollment with label `default`. The text enrollment interface was slow; the GUI's visual guidance worked better.
5. While unlocked, run `time gaze test` and confirm recognition.

Recorded selected parameters are in [the example](../config/gaze-settings.example.toml). This is not a full configuration or an automatic security profile.

## Omarchy integration

While the desktop is unlocked, run as the normal user:

```bash
gaze-omarchy enable
gaze-omarchy doctor
```

If plugin `com.gundulabs.gaze.lock` is unknown, the following resolved registration on the recorded system:

```bash
omarchy-shell shell rescanPlugins
gaze-omarchy enable
gaze-omarchy doctor
```

If enabling fails, use `gaze-omarchy disable` to restore the stock locker before investigating. Do not lock until readiness is confirmed. Test password fallback with a recovery path available, then normal lighting, darkness and lid resume.

Recorded test:

```text
Face recognized: default (880ms)
real 0m0.903s
```

This is one sample, not an end-to-end unlock benchmark or a security guarantee. The integration doctor reported readiness. The earlier doctor warning about missing privileged PAM entries was intentional under the screen-only policy.

## Maintenance and recovery

After Gaze or Omarchy updates, check `gaze-omarchy doctor` and inspect PAM again. While unlocked, run `gaze-omarchy disable` before removing its package. Do not restore old full PAM configurations blindly. Verify disk backing for biometric storage using `findmnt -T /var/lib/gaze`. Re-enrollment may be necessary after hardware replacement.

Upstream references: [Gaze Omarchy guide](https://gaze.gundulabs.com/guide/omarchy), [PAM guidance](https://gaze.gundulabs.com/guide/pam).
