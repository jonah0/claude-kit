# claude-kit

A Claude Code skill that sets up and maintains a working process for repos where one owner runs the product and Claude sessions do most of the dev, git and GitHub work: how Claude talks to the owner, issues, git and CI, docs, known traps, and specialist skills.

This folder **is** the skill. Copy it into a repo's `.claude/skills/claude-kit/` and ask Claude to set the repo up. The skill costs one line of context per session until it's used.

## What's inside

```
SKILL.md            entry point: versions, ground rules, which guide to read
CHANGELOG.md        semver releases, written so Claude can apply them
guides/             setup.md  migrate.md  apply-update.md  update-skill.md
templates/
  claude/           becomes the repo's .claude/ (CLAUDE.md.template → CLAUDE.md)
  doc/              becomes doc/ (spec, research, wiki)
  gitignore.txt     merged into .gitignore
hooks/check-update.sh   optional session-start check for updates
```

## How it works

- **Installed version**: `metadata.version` in SKILL.md. **Applied version**: one line in the repo's `.claude/claude-kit-applied`.
- **Setup or migration** copies the templates into the repo's own `.claude/`. From then on the repo owns those files and edits them in place. Each rule exists once, in the repo.
- **The skill folder is never edited inside a repo.** Updating the skill replaces the folder whole. Applying an update is a separate step: Claude reads the new CHANGELOG entries, reports what would change in this repo, waits for your OK, then merges them into the repo's files and opens a PR.
- **You start every setup, migration and update.** Claude never runs one on its own.

## Use it in a repo

1. Copy the latest release in, from the repo's root. For a specific version, replace the `v=$(…)` part with `v=v0.1.1` (versions are under Releases):
   ```bash
   u=https://github.com/jonah0/claude-kit.git && v=v$(git ls-remote --tags --refs "$u" 'v*' | sed 's#.*refs/tags/v##' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1) && d=$(mktemp -d) && git -c advice.detachedHead=false clone -q --depth 1 --branch "$v" "$u" "$d" && mkdir -p .claude/skills/claude-kit && rsync -a --delete --exclude .git --exclude .gitignore "$d/" .claude/skills/claude-kit/ && echo "Installed claude-kit $v"
   ```
2. Ask Claude: "Set this repo up with claude-kit" (or "Migrate this repo to claude-kit" if it already has a Claude setup).

## Updating

When a new version is out, ask Claude in the repo: "Update the claude-kit skill", then "Apply the claude-kit update". Claude shows what would change before touching anything.

## Releasing (for maintainers and forks)

1. Change the templates or guides.
2. Add a CHANGELOG entry in its format: every change with its file, action, exact text, how to merge into a repo that edited the file, and any owner decision. Pick the version by semver.
3. Set `metadata.version` in SKILL.md to match, and point `metadata.source` at your repo if you forked.
4. Commit, tag `v<version>`, push with `--tags`.
5. On GitHub, draft a release from tag `v<version>`, titled `v<version>`, and paste this version's CHANGELOG section into the release.

## Not universal

- `templates/claude/settings.json` assumes the macOS sandbox; a machine's managed policy overrides it (`local-sandbox` skill). Claude can't edit settings: it drafts, you commit.
- The kit repo is public, so sessions and the update check read it without any token. A private fork needs each repo's token to have read access to it.
