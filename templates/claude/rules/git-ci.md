# Git, GitHub and CI

## Access

- `gh` and git share one token scoped to this repo, in its own `GH_CONFIG_DIR` (`settings.local.json`). Git reaches it through `gh auth git-credential`, set by env vars only. Never touch global git config.
- Never look for or Read other credentials (keychain, the rest of `~/.config/github`, `~/.ssh`).

## Branches and PRs

- `<topic>` branches, rebased onto fresh `main` before pushing. Never force-push `main`.
- Merge each working increment once checks pass. Resolve conflicts keeping both intents; if unsafe, leave it unmerged and file a Task.
- One area per commit, plain messages. Delete merged branches, or list them in an issue.
- One scope per PR, usually one issue (`Fixes #N`). **The PR title is the changelog line**: write it for the owner.

## CI

- CI minutes bill the owner. Heavy jobs run only by label or by hand, once per release, after the local suite passes. Before adding a job label, triggering a workflow, or waiting on CI, load the `github-ci` skill.
