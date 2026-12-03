# Migrate

For a repo that already has its own Claude process (`CLAUDE.md`, `AGENTS.md`, `.claude/rules/`, skills, memory files) and wants the kit's. The goal: every rule exists once, in the repo's `.claude/`, and nothing the repo learned is lost.

1. **Inventory** every instruction source: `CLAUDE.md` files at any depth, `AGENTS.md`, `.claude/` (rules, skills, memory, settings, hooks), `.cursorrules` and similar, and docs that hold process rules.
2. **Sort each rule** into one of:
   | Bucket | Then |
   |---|---|
   | The kit has it, same meaning | use the kit's text; drop the repo's |
   | The kit has it, the repo's differs | ask the owner: kit's or repo's wording? the winner goes in the kit's file, in place |
   | Repo-specific fact | `.claude/project.md` |
   | Repo-specific rule or trap | the matching `.claude/rules/` file, or a new topic file there |
   | Specialist how-to | a repo skill in `.claude/skills/` |
   | Outdated or contradicted | drop, listed for the owner |
   | Useful to every repo | keep it here, and note it for the owner as a kit candidate |
3. **Impact report**: one table, a row per rule: where it is now, its bucket, where it goes. Wait for the owner's answers and OK.
4. **Apply** on a branch: copy the templates as in [setup](setup.md#b-set-up-the-process) steps 3–4, then move the repo's rules per the table. Use `git mv` where a file moves, so history follows it. Delete old files only once their content is placed.
5. **Check**: every row in the table is done; no rule appears twice; links resolve; the [size budget](../SKILL.md#size-budget) holds.
6. **Record the version** in `.claude/claude-kit-applied` and open the PR, with the table in its body.
7. List any owner steps from [setup](setup.md) step 7 the repo still lacks (token, labels, issue types).
