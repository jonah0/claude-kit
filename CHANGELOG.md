# Changelog

Claude applies these entries to repos (`guides/apply-update.md`), so each one must be exact.

## Versioning (semver)

- **Major** (`1.0.0` → `2.0.0`): breaking. A repo has to restructure, a template file is renamed or removed, or the owner must decide something before it applies.
- **Minor** (`0.1.0` → `0.2.0`): adds or changes a rule, skill, template or guide. Applies without restructuring.
- **Patch** (`0.1.0` → `0.1.1`): wording or fixes that change no behavior.
- Each release is a git tag `v<version>`, matching `metadata.version` in SKILL.md.

## Entry format

```
## <version> (YYYY-MM-DD), <major | minor | patch>

<one line: what this release is for>

### <version>-<n>: <short title>
- Template: templates/claude/rules/owner.md → .claude/rules/owner.md
- Action: add | replace | remove | rename | skill-only (nothing to apply)
- Text: the exact text to add, or the old and new text for a replace
- If the repo changed this file: how to merge it, or "ask the owner"
- Owner decision: none | <the question to ask first>
```

Name files as plain paths in backticks (`guides/migrate.md`), never as Markdown links. A section is pasted as-is into its GitHub release, where relative links don't resolve.

## 0.1.1 (2026-12-03), patch

Docs only: CHANGELOG sections paste cleanly into GitHub releases.

### 0.1.1-1: Plain file paths in the CHANGELOG
- Template: none (`CHANGELOG.md` and `README.md` in the kit only)
- Action: skill-only (nothing to apply)
- Text: CHANGELOG names files as plain paths, not links; README "Releasing" adds the GitHub release step
- If the repo changed this file: not applicable
- Owner decision: none

## 0.1.0 (2026-12-03), minor

First release: templates, setup, migration and update guides, optional update check.

### 0.1.0-1: Initial templates
- Template: all of `templates/`
- Action: add
- Text: the files as they are
- If the repo changed this file: not applicable (first install; see `guides/migrate.md` for repos with an existing setup)
- Owner decision: which specialist skills to keep (setup step)
