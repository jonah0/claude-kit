---
name: claude-kit
description: Sets up, migrates and updates this repo's Claude working process (rules, memory, issue and git habits, specialist skills) from versioned templates. Use only when the owner asks to set up a repo, adopt or migrate to the kit, apply a kit update, or update the kit skill itself. Not for everyday tasks.
metadata:
  version: 0.1.1
  source: https://github.com/jonah0/claude-kit
---

# Claude kit

A versioned set of templates for running a repo with Claude: rules that load every session, memory, project facts, and on-demand skills. Version: `metadata.version` above. Changes: [CHANGELOG.md](CHANGELOG.md).

## Two versions

- **Installed**: this skill's `metadata.version`.
- **Applied**: the single line in `.claude/claude-kit-applied` (for example `0.1.0`), the kit version whose changes this repo has taken in. No file means the kit was never applied.

They differ between updating the skill and applying the update. Every changelog entry above _applied_ and up to _installed_ is pending.

## Ground rules

- **Never edit this skill's folder in a repo.** It stays an exact copy of a kit release. The repo's own rules live in its own `.claude/` files, copied from `templates/` and then the repo's to change.
- **The owner starts every setup, migration and update.** Never run one on your own initiative.
- **Report impact first, then wait for the owner's OK**, before changing any file.
- **Work on a branch and open a PR.** The owner reviews the diff.
- **Local steps for the owner get paste-ready commands**, one `bash` block each, with one line on what it does.

## Pick a guide

| The owner asks to…                                                   | Read                                             |
| -------------------------------------------------------------------- | ------------------------------------------------ |
| set up a repo that has no Claude process, or create a brand-new repo | [guides/setup.md](guides/setup.md)               |
| move an existing Claude setup onto the kit                           | [guides/migrate.md](guides/migrate.md)           |
| apply kit changes that are installed but not yet applied             | [guides/apply-update.md](guides/apply-update.md) |
| get a newer version of this skill                                    | [guides/update-skill.md](guides/update-skill.md) |

## What's in here

- `templates/claude/` becomes the repo's `.claude/` (`CLAUDE.md.template` → `CLAUDE.md`).
- `templates/doc/` becomes `doc/`. `templates/gitignore.txt` merges into `.gitignore`.
- `hooks/check-update.sh`: an optional session-start check for pending and newer versions ([guides/update-skill.md](guides/update-skill.md#optional-update-check)).

## Size budget

Text that loads every session (`.claude/CLAUDE.md`, `.claude/MEMORY.md`, and `.claude/rules/` files without `paths:`) stays under 12,000 characters. Check it with:

```bash
cat .claude/CLAUDE.md .claude/MEMORY.md $(grep -rL '^paths:' .claude/rules --include='*.md') | wc -c
```

Over budget? Move detail into a skill before adding more.
