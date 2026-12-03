---
name: templates
description: Fill-in templates for a brief to a subagent or new session, a step only the owner can do (clicks or a local command), a decision issue, and a lead checkpoint comment. Load before writing any of these.
---

# Templates

## Brief

For every subagent or new session: it knows only what the brief says.

```
Goal (deliverable, not activity): …
Context: the project in two sentences.
Ruled out: …
Look at: paths, URLs (not pasted content).
Scope: area X; read-only?; no install/commit/push/delete unless …
Stop when: …
Report: where, shape, when.
House rules: never name the owner; no polling (background, end turn, you'll be
woken); no rm -rf; no new sessions; no scripts as root (cloud); report only
what you verified; American English; merge policy: …; log progress on issue #N.
```

## Owner-only step

In a browser or app:

```
One quick step only you can do (about N minutes, once):
1. Open <exact page>.
2. Click <button> → <option>.
3. Paste <value> / choose <setting>.
Tell me when it's done and I'll take it from there.
Why: <one plain sentence>.
```

On the owner's machine:

````
One quick step only you can do:
<one line: what this command does>
```bash
<command, absolute paths, ready to paste>
```
Tell me when it's done (or paste the output) and I'll take it from there.
Why: <one plain sentence>.
````

## Decision issue

Labeled `decision`. Close it once decided.

```
Context: <why this came up, with links>
Options:
1. <option>: <cost, risk>
2. <option>: <cost, risk>
Choice: <option>, by <owner | Claude>, YYYY-MM-DD
Reasons: <one to three lines>
```

## Lead checkpoint

A comment on the milestone's umbrella issue, so any session can take over.

```
Checkpoint YYYY-MM-DD
Done since last: <items with links>
In flight: <item → session/role, state>
Waiting on the owner: <questions>
Next: <ordered list>
```
