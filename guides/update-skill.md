# Update the skill

Replaces this skill's folder with a newer kit release. It changes no repo rules: that's [apply-update](apply-update.md), a separate step.

1. **Find the newest release**: the highest `v*` tag on the kit repo (`metadata.source` in SKILL.md). If this session's token can read it:
   ```bash
   git ls-remote --tags --refs <source> 'v*'
   ```
   Otherwise ask the owner for the version they want.
2. **Summarize** the CHANGELOG entries between the installed and the new version for the owner, majors first. Wait for the OK.
3. **Replace the folder** on a branch, whole, with no local edits ([getting a version](#getting-a-version)).
4. **Commit** "Update claude-kit skill to <version>", then offer to [apply the update](apply-update.md) in the same PR.

## Getting a version

If the token can't read the kit repo, give the owner this command, run from the repo root. It downloads the chosen version to a temporary folder and replaces the skill's folder with it:

```bash
d=$(mktemp -d) && git clone -q --depth 1 --branch v<version> <source> "$d" && rsync -a --delete --exclude .git --exclude .gitignore "$d/" .claude/skills/claude-kit/
```

## Optional update check

`hooks/check-update.sh` runs at session start and prints one line when:

- the installed version is ahead of `.claude/claude-kit-applied` (an update to apply), or
- the kit repo has a newer `v*` tag (checked at most once a day; silent when offline or without access).

It changes nothing. To turn it on, the owner adds this to `.claude/settings.json` (Claude can't edit settings):

```json
"hooks": {
  "SessionStart": [
    { "matcher": "startup", "hooks": [
      { "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/skills/claude-kit/hooks/check-update.sh\"" }
    ] }
  ]
}
```

It's the one hook allowed a network call. It won't run where the machine's managed settings allow only managed hooks.
