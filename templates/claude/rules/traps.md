# Traps

Check before debugging. **Symptom**: cause → fix. Platform traps live in skills: `local-sandbox`, `cloud-container`, plus the specialist ones. General debugging habits: the `debugging` skill. Add this repo's own traps here, dated.

- **`gh` 403 "GraphQL is not available" (cloud)** → `gh api` REST, bodies via `-F body=@file`.
- **`--paginate` fails** → `&page=N`. **`search/issues` 422** → add `is:issue` or `is:pull-request`.
- **Can't delete branches, make repos, tags or releases (cloud)** → list branches in an issue; repos and tags are owner steps; CI makes releases.
- **Wrong history answers in cloud** (shallow clones) → `git fetch --deepen`, or say so.
- **Claude can't edit its own settings or permissions** → draft the JSON; the owner commits it.
- **Writes to `.claude/` prompt the owner even in auto mode** → make `.claude/` edits while the owner is present.
- **Hooks can't set env vars** → hooks only remind or warn; no installs or network.
- **A script "succeeded" while failing** (`>/dev/null 2>&1 || true`) → log to a file, print a one-line summary.
