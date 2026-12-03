# Apply an update

Takes kit changes that are installed (this skill's version) but not yet applied (`.claude/claude-kit-applied`) into the repo's own files.

1. **Find the pending entries**: every [CHANGELOG](../CHANGELOG.md) entry above the applied version, up to the installed one, oldest first. None? Say so and stop.
2. **Impact report** before touching anything. For each entry:
   - what it changes in _this_ repo, in plain words;
   - whether the repo has changed that file since it was applied (compare with the template text the entry replaces), and how you'd merge;
   - any owner decision the entry asks for.
     Flag major versions first. Wait for the owner's OK and answers.
3. **Apply** on a branch, entry by entry, in order:
   - `add`: insert the exact text where the entry says.
   - `replace`: swap the old text for the new. If the repo changed it, merge as the entry and the owner said; never silently overwrite a repo change.
   - `remove` / `rename`: as stated, with `git mv` for renames.
   - Skipped specialist skills stay skipped.
4. **Check**: links resolve, no rule appears twice, the [size budget](../SKILL.md#size-budget) holds.
5. **Record**: set `.claude/claude-kit-applied` to the installed version.
6. **PR** titled "Apply claude-kit <old> → <new>", listing each entry and what happened to it.
