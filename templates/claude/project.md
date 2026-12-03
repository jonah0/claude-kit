# Project

This repo's facts. Fill in every `<…>`. Delete any row or section that doesn't apply.

## Basics

| | |
|---|---|
| Product | <one sentence: what it is, for whom> |
| Repo | `<org>/<repo>` |
| Token config dir | `~/.config/github/<repo>` ([access](rules/git-ci.md#access)) |
| Default branch | `main` |
| Current milestone | <link>, umbrella issue <link> |

## Areas and roles

Each area has exactly one writing role at a time (`team` skill).

| Area (paths) | Writer | Status |
|---|---|---|
| `doc/spec/`, `.claude/`, intake issues | Lead | staffed |
| `<app>/` | <App> lead | <staffed / not yet> |
| `<prototypes>/` | Design | <staffed / not yet> |
| `decks/`, other audience-facing material | Communications | on demand |

## Labels

The universal labels are in the `issues` skill. Area labels for this repo: `<area1>`, `<area2>`.

## CI

| Trigger | Jobs |
|---|---|
| `main` push | <build, fast tests, release> |
| PR | nothing, unless labeled |
| Job-trigger labels (heavy, billed) | <`run-e2e` → browser suite> |

## Commands

| What | Command | Notes |
|---|---|---|
| Install | <…> | run in the background |
| Test one | <…> | |
| Full suite | <…> | once, before merging |
| Dev server | `.claude/launch.json` entry `<name>` | |

## Hosts and deploys

| What | Where | Check after merge |
|---|---|---|
| <web app> | <https://…> | <curl for 200 / version string> |

## Modules turned on

- [ ] [iteration rounds](modules/iteration-rounds.md): versioned design or prototype rounds the owner reviews

## Specialist skills kept

Delete the folders of the skills this repo doesn't need, and list the ones you keep here: `figma-mcp-traps`, `android`, `pptx-decks`, `web-hosting`.
