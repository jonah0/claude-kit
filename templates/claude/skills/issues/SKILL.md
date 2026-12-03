---
name: issues
description: This repo's GitHub issue types, labels and board, and how to tidy issues without losing information (dedupe, merge, close stale ones, close empty milestones). Load before filing, typing, labeling or closing an issue, and before any cleanup pass. The Librarian role's main job.
---

# Issues

The always-on habits are in `rules/tracking.md`. This adds the details.

## Types

Set the GitHub issue type through REST (`type=`).

| Type | For → contents |
|---|---|
| Task | non-bug work, with sub-issues if it's big → plan, follow-ups |
| Bug | → symptom, cause, fix |
| Feature | new user-facing behavior → user story, spec link |
| none | gotchas, research, ideas, decisions |

## Labels

Use only these, plus the area labels in [project.md](../../project.md#labels). A new label needs the owner's OK.

| Label | For → contents |
|---|---|
| area labels | the area; no label means repo-wide |
| `idea` | unscoped, such as owner asides → size, cost |
| `decision` | significant, deferred, or likely to puzzle someone later → context, options, choice, reasons (`templates` skill); close once decided |
| `enhancement`, `documentation` | the kind of PR, when it closes no issue |
| `wontfix` | closed without doing it |

## Board

If the owner watches a project board, its built-in workflows add issues and move cards. Sessions can't read the board with a repo-scoped token, so keep issues current and let the workflows move the cards.

## Cleanup

The Librarian trims, dedupes, links and closes stale issues. It doesn't file intake issues (the lead does), and it proposes doc fixes to each doc's writer.

Cleanup never loses information:

- Merge duplicates without dropping any decision, reason, SHA or owner quote.
- Shrink folded comments to one-line pointers to where their content now lives. Never delete them.
- Skip anything with activity in the last 24 hours.

Pass:

1. List open issues through REST, one page at a time (`&page=N`).
2. For each, check `main`: already resolved? Close as `completed`, citing the evidence (merged PR URL or file path).
3. Duplicates: keep the older issue, fold the newer one's facts in, close the newer as `duplicate`.
4. Close milestones with no open issues.
5. Check MEMORY.md for stale pointers and propose fixes to the lead.
6. Branches, worktrees, disk: **list** cleanup candidates for the owner, with paste-ready commands. Never perform them.
7. Report what you closed and merged (with links) and what's left for the owner.
