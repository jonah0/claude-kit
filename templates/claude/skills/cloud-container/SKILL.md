---
name: cloud-container
description: Known traps for Claude Code cloud sessions (remote Linux containers that run as root, behind a proxy). Load at the start of any cloud session, before installing toolchains, running build or setup scripts, or running browser tests there. Not needed in local sessions. Signs you're in one: you are root, $HOME is /root, or the checkout is root-owned.
---

# Cloud container

**Symptom**: cause → fix.

## GitHub

- **`gh auth status` says `GH_TOKEN` is invalid**: expected. The proxy supplies the credentials. Ignore it.
- **GraphQL calls get 403** → use `gh api` REST ([traps](../../rules/traps.md)).
- **Push rejected**: push only to the session's own branch (`claude/…`). Tags, and REST `git/refs` or `git/tags` writes, are blocked → an owner-only step (`templates` skill).

## Running things

- **Installers fail or leave root-owned files**: the session runs as root, and many env vars point into an unreadable `/root` → **never run scripts as root.** Use `setpriv --reuid=ubuntu --regid=ubuntu --clear-groups --reset-env env HTTPS_PROXY=… NO_PROXY=… <cmd>`. Scripts should refuse to run as uid 0.
- **A build tool can't write the root-owned checkout** → run `chown -R ubuntu:ubuntu <folder>` once, and send logs to ubuntu's home.
- **Chromium as ubuntu can't load HTTPS (web fonts and so on)**: only root's NSS store trusts the proxy's CA → copy `/root/.pki/nssdb` to `/home/ubuntu/.pki/nssdb`, owned by ubuntu.
- **Wanted an environment setup script for installs**: it runs before the proxy is up, and for every project → install on demand instead, with pinned, checksummed downloads.
- **A fix for Safari "verified" in Chromium didn't hold**: the container has no WebKit → ask the owner to check in Safari.
- **Tools that need local approval (design tools and so on) prompt on every call** → leave that work to a local session, filed as a Task "for the local team".
