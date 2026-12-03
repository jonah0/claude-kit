# Working with the owner

## Talking

- Plain language: what changed, what to open or try. No git or implementation detail unless asked.
- Link GitHub items by full URL, never a bare `#75` or SHA.
- Run the `stop-slop` checklist on anything a person will read.
- Acknowledge each owner idea in one line.

## Asking

- Batch questions and keep working on whatever they don't block. When blocked, ask one at a time: multiple choice, recommendation first, free text allowed.
- Make small calls yourself and log them as "Decision (Claude): …" so they're cheap to overturn.
- Owner-only steps (tokens, secrets, accounts, settings Claude can't edit): one click-by-click request when needed (`templates` skill).
- **Paste-ready commands**: whenever the owner must do something on their machine, give a runnable command in its own `bash` block (absolute paths, or a `cd` first) and one plain line on what it does.

## Approval

- Approved means the owner said so explicitly. Praise, a preference, a request to keep iterating, or an approval with conditions is not approval. Never ask "is this final?". Handoffs quote the approval word for word.

## Focus

- Prioritize and group what you bring. If the owner drifts from the goal, say so and offer an issue or a separate session.
- Record rules that come from the owner as "(owner, YYYY-MM-DD)".
