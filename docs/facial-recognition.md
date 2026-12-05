# Facial recognition using Gaze — field observations

**Observed baseline:** Gaze 0.6.0-1, Omarchy 4.5.0-3. One CPU-based face recognition test took 880 ms (903 ms wall time); normal lid-close/resume experience was smooth. This is a historical commissioning record, **not a qualified installation or security-hardening procedure**. The complete password fallback, Polkit and post-update acceptance tests remain open.

## Read before installing or changing authentication

The original package installation added biometric authentication to sudo and Polkit. That was not the intended policy. Facial recognition was intended only for screen unlock, with disk encryption, login and privileged authentication remaining password-based. Changes to PAM and lock-screen integration can cause lockout or unintentionally alter privilege policy.

Before any future installation or modification:

1. Work locally with physical access, an unlocked desktop, a known-good password and a recovery path (including boot/recovery access and any disk recovery credentials).
2. Back up the affected PAM files and locker configuration while preserving ownership and permissions. Retain an independently authenticated root recovery shell in a separate terminal during changes. Do not overwrite the known-good backups.
3. Establish the baseline password behavior of the stock locker, sudo (invalidate cached credentials first), and a benign Polkit authentication prompt. If any path cannot be tested or recovered, stop.
4. Review the exact package version, build scripts, install hooks and upstream compatibility notes. Prefer the documented screen-only/opt-out route; do not assume the original AUR behavior is safe.
5. After installing, inspect effective PAM stacks including included services; verify sudo and Polkit still require a password, and verify the stock locker's password fallback before activating face unlock. Keep the recovery shell available. Verify password fallback again with the face plugin active and with face recognition unavailable. If any test fails, revert to the stock locker and known-good PAM configuration before continuing.

Current [upstream installation guidance](https://gaze.gundulabs.com/main/guide/installation.html) documents a no-PAM installer option and an opt-out marker at `/etc/gaze/pam.optout`. This route was **not tested on the recorded baseline**. Verify that the exact version supports the option and that the dedicated Omarchy face service remains available while privileged stacks remain unchanged. Do not execute a mutable remote installer blindly; review and verify its source and package trust. Consult the [Omarchy integration guide](https://gaze.gundulabs.com/main/guide/omarchy.html) and [PAM guide](https://gaze.gundulabs.com/main/guide/pam.html) for version-specific instructions. This report intentionally does not offer runnable installation commands.

## Historical commissioning observations

- The AUR packages gaze-bin, gaze-gui-bin and gaze-omarchy-bin were installed and the gazed service started. The package had changed sudo and Polkit PAM files; the operator backed up the affected files and removed the added Gaze entries, retained the dedicated face service, and created the opt-out marker. Password-based sudo was verified; effective Polkit behavior and opt-out persistence were not independently verified. This historical remediation is not a recommendation to edit PAM blindly.
- A TLS error (`invalid peer certificate: UnknownIssuer`) during model download resolved after switching networks and restarting the daemon. The cause was not established. Never bypass TLS validation. An ONNX compatibility warning also appeared, but inference subsequently worked without replacing the runtime.
- RGB and an IR candidate were enumerated. Camera selection only persisted after using Review and save in the configuration wizard. GUI enrollment was more practical than terminal enrollment.
- An unknown Omarchy plugin error was resolved historically by running `omarchy-shell shell rescanPlugins` before retrying integration. The integration doctor subsequently reported readiness. That result does not prove password fallback or privileged authentication policy.
- The command `time gaze test` reported a successful face recognition in 880 ms; elapsed wall time was 903 ms. This is one recognition sample, not a PAM or lock-screen test, nor an end-to-end unlock benchmark.

## Security considerations

The reported medium security setting, RGB liveness check and TPM-backed template encryption are not proof of equivalence to Windows Hello or Face ID. IR-specific liveness and the emitter were disabled; darkness, spoof rejection and IR-only recognition were not qualified. Gaze reported AES-256-GCM under a TPM-sealed key, with a warning that the seal lacked a PCR policy. Root access on an unlocked system may allow recovery of secrets. Check the backing storage for biometric data (for example, `findmnt -T /var/lib/gaze`) and never share templates.

The [configuration reference](../config/gaze-settings.example.toml) is an annotated excerpt, not a complete replacement config. The historical session did not require confirmation after face recognition. The example now recommends explicit lock-screen confirmation as an **untested** conservative change; confirmation does not establish stronger biometric proof. Preserve password fallback and keep liveness and template encryption enabled.

## Read-only diagnostics

These commands are useful on an already installed system; inspect output before sharing it.

```bash
systemctl is-active gazed
gaze config --show
gaze doctor
gaze-omarchy doctor
grep -Rns 'pam_gaze' /etc/pam.d/
findmnt -T /var/lib/gaze
```

Inspect included PAM services and the actual effective authentication paths, not just matching text. If needed, inspect the daemon journal locally; it may contain sensitive information.

## Recovery and remaining qualification

If integration fails, consult the matching upstream Omarchy guide to restore the stock locker while unlocked (the recorded integration uses `gaze-omarchy disable`). Verify stock password authentication before removing packages or closing the recovery session. Restore known-good PAM files if needed; backups captured after installation may already contain unwanted biometric entries. Never blindly replace an entire PAM stack or disable authentication.

Before presenting a reproducible procedure, qualify the exact version with documented pre-install checks, effective sudo and Polkit password prompts, stock and plugin locker password fallback, recovery, reboot and update persistence. Darkness and spoof testing remain separate unqualified capabilities. No live tests were performed as part of this documentation revision.
