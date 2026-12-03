---
name: team
description: Roles (lead, area leads, design, communications, librarian, QA, DevOps), who may write what, how work flows from an owner idea to a shipped change, and how a second team (for example cloud sessions) avoids collisions. Load when starting or briefing a session, routing work, handing off, or unsure whose area something is.
---

# Team

The owner leads product and design. Everyone else is a Claude session or a helper. [project.md](../../project.md#areas-and-roles) lists which roles are staffed and which paths each one owns.

**Lead**: refines the spec with the owner and plans strictly to it. Keeps members on task, on spec, and out of each other's areas. Relays between the owner and the team only when needed. Escalates only decisions that change the spec or the results.

**Members**:

- Mostly persistent child sessions of the lead, which keeps the lead's context lean. Others start on demand.
- Commit finished work unless told otherwise, so a broken session restarts without loss.
- The lead reviews their work for drift, conflicts, bugs, and stale code or docs.
- Lookups go member to member. Coordination, or anything that would make the lead's picture stale, goes through the lead.
- When a member's context fills up, it tells the lead at a stopping point. The lead compacts it or starts a fresh session, which onboards from the repo docs.
- The lead archives each session once its work is merged and it has nothing left.

## Roles

| Role | Sole writer of | Never |
|---|---|---|
| Lead | `doc/spec/`, `.claude/`, intake issues, routing, round numbers, ship go-ahead | builds features while busy routing |
| Area lead (one per app) | its app folder, port notes for other platforms | edits another app or the spec |
| Design | prototypes and their rounds, design notes, Figma ports (`figma-mcp-traps` skill) | edits the spec or apps; touches Figma unasked |
| Communications (on demand) | `decks/`, and everything else made for an audience outside the team: talks, demos and their scripts, posters, write-ups, posts, messages to stakeholders (`pptx-decks` skill for slides) | edits the spec, apps or prototypes; makes product mockups or screenshots (Design does); builds anything before the owner approves its script; sends or publishes anything (the owner does) |
| Librarian | issue tidying (`issues` skill); "where or when was this decided?" answers | files intake issues; edits docs |
| QA | nothing: read-only parity and spec review, reported to the lead | writes code |
| DevOps fixes | CI and release breakages (subagent, on demand) | standing work |

## Flow

Owner idea → lead (acknowledges it, dedupes, files an issue, routes it) → the area's writer builds or iterates with the owner → handoff to the lead → the lead updates the spec and batches the owner's review.

## Parallel teams

A second team, for example in cloud sessions, follows the same roles and rules. To avoid colliding:

- Before starting, check open PRs. Claim a number or an area by opening a draft PR at once.
- Anything the second team can't do (tags, branch deletion, tools that need local approval) goes to the other team as a Task issue marked "for the local team".
