# Native SSH agent and development workflow

The system had a native OpenSSH systemd user socket available but disabled. A terminal without `SSH_AUTH_SOCK` prompted for the encrypted SSH key's passphrase even when another terminal had loaded the key.

## Use one local agent

Inspect installed services and avoid creating another agent if one already works:

```bash
systemctl --user list-unit-files | grep -Ei 'ssh|keyring|gcr'
systemctl --user enable --now ssh-agent.socket
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
ssh-add -l
```

If the intended key is not loaded, add it for eight hours:

```bash
ssh-add -t 8h ~/.ssh/id_ed25519
```

Keep the key encrypted on disk. A loaded agent can sign for the user until the key expires or the agent exits; a screen lock does not automatically clear the cache. Use your own key path and verify the GitHub host fingerprint against [GitHub's published fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) before accepting it.

## Persistent discovery

Merge [this example](../config/ssh-config.example) into `~/.ssh/config` before general host rules. Verify:

```bash
ssh -G github.com | grep '^identityagent'
ssh -T git@github.com
```

The host-specific `IdentityAgent` resolves the user runtime socket without relying on Bash's agent variable. GitHub's test normally exits with status 1 even after successful authentication (no interactive shell access). Authentication and a Git pull without a new passphrase were observed; fresh-login/reboot behavior remains untested. The key must still be loaded after reboot or expiration.

For direct `ssh-add` in interactive Bash, use the optional environment block in [bashrc.example](../config/bashrc.example). That example also includes VS Code shortcuts and a Gaze diagnostic alias. It is a customization layer, not a full Omarchy startup file; the agent environment block and reload alias were suggested but not independently confirmed applied.

```bash
bash -n ~/.bashrc && source ~/.bashrc
```

For an ordinary source repository, inspect its previous local setting and then opt in to fast-forward-only pulls if appropriate:

```bash
git config --local --get pull.ff
git config --local pull.ff only
```

This refuses a non-fast-forward pull. Run these commands in the intended repository, not a synchronized note vault. Record and restore any previous local value on rollback; if it was absent, use `git config --local --unset pull.ff`. A global fast-forward-only setting was reported in the original session; the local approach limits scope and was not independently exercised.

Other useful built-in tools include Zoxide (adaptive directory navigation) and the Omarchy LazyVim environment. Start by learning their default commands before adding custom plugins. A portable terminal workflow can complement VS Code without requiring its replacement.

## Rollback

Remove only the added host-specific agent setting and optional Bash block/aliases, preserving existing hosts and keys. If retiring the native agent, first review other applications that rely on it, remove cached identities and stop/disable the user socket/service. Never delete keys or known_hosts as routine rollback.
