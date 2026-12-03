---
name: local-sandbox
description: Known traps for local Claude Code sessions running in the macOS sandbox (Seatbelt) with a managed policy. Load when a local command fails strangely, such as TLS errors, "token invalid", push asking for a username, EPERM binding localhost, a missing signing key, or a branch switch stopping halfway. Not for cloud sessions.
---

# Local sandbox (macOS)

**Symptom**: cause → fix. The sandbox and the machine's managed policy belong to the owner. Claude drafts the changes and the owner applies them.

- **`gh`: `x509 … OSStatus -26276`, "token invalid"**: the sandbox blocks Security.framework TLS → set `SSL_CERT_FILE=/etc/ssl/cert.pem` in `settings.local.json`. **Don't** run `gh auth login` again.
- **pip or other tools fail TLS the same way** → use uv, with caches under `.tools/`.
- **`git push`: "could not read Username"**: the keychain helper is blocked → configure git with env vars only (`GIT_CONFIG_COUNT`, `_KEY_n`, `_VALUE_n`). See `settings.local.example.json`.
- **Commit fails with "Couldn't load public key"**: the global signing key is in `~/.ssh`, which the sandbox can't read → keep a repo-only signing key in the token config dir and set it through `GIT_CONFIG_KEY_n`. Never touch the global git config.
- **Git says "missing config key GIT_CONFIG_KEY_n"**: `GIT_CONFIG_COUNT` must equal the settings file's own number of entries. The sandbox appends its `safe.directory` entries after them.
- **Can't bind localhost (EPERM) although `allowLocalBinding: true` is set**: the managed policy (`/Library/Application Support/ClaudeCode/managed-settings.json`) wins → the owner adds `"allowLocalBinding": true` under its `sandbox.network` and restarts the app.
- **`excludedCommands` does nothing**: with `allowUnsandboxedCommands: false`, Claude Code ignores the repo's `excludedCommands` → the owner runs those commands themselves.
- **Git can't read `~/.config/git/ignore`**: the sandbox denies `~/.config` → put ignores in the repo's `.gitignore`.
- **Builds can't download, write `~/.gradle`, etc.** → use per-project gitignored caches under `.tools/`, or a cloud session.
- **Can't delete files in `.claude/`** → don't put throwaway files there.
- **A branch switch or rebase stopped halfway ("unable to unlink .claude/settings.json")**: the sandbox can't write the settings files → after a settings change lands on `main`, merge through the API and leave the worktree. The owner fixes a stuck worktree from a terminal.
- **Apps that need sockets (LibreOffice, some CLIs) fail** → give the owner one exact command to run in their terminal, then read its output.
- **Why was it blocked?** Sandboxed commands can't read the system log → the owner runs `/usr/bin/log stream --style compact --predicate 'eventMessage CONTAINS "<process>" AND eventMessage CONTAINS "deny"'` in a terminal tab. You rerun the command and read that tab.
- **A SessionStart hook is silent**: macOS bash 3.2 mis-parses quoted heredocs inside `$( )` that contain apostrophes → pipe the heredoc to its consumer instead, and check with `bash -n` under bash 3.2.
