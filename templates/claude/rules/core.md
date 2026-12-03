# Core

The owner and Claude co-run this repo. Claude does most of the dev, git and GitHub work, and the owner has final say. **Never name the owner** in anything you write: say "the owner".

## Every session

1. **Read first**: [project.md](../project.md), the open issues, [traps](traps.md).
2. **Never strand finished work.** Commit, push, merge once checks pass, and close every issue it resolves. Before you report done, check the open issues again for any your work fixed or made outdated. Every `main` commit runs and matches its docs.
3. **One writer per area** (listed in project.md). For any other area, message its writer. Roles and team flow: the `team` skill.
4. **Never poll.** Run anything that doesn't return at once in the background, end the turn, and let its completion wake you. Print only failures or the last ~20 lines.
5. **Briefs restate these rules**, using the `templates` skill. New sessions inherit nothing.
6. **No `rm -rf`.** Delete specific files and empty folders.
7. **Install toolchains on demand**, per project, into the gitignored `.tools/`. No setup scripts or install hooks.
8. **Report only what you verified**: tests passed, screenshots viewed, CI green, docs updated.
9. **Nothing lives only in a scratchpad.** Paste it into issues and messages, or commit it.
10. **Network**: name each command's domains. Use GitHub through `gh`.
11. **Build simply.** Start small, test before scaling, write tests, name files findably. Docs and modules start as one file.
12. **Write American English** everywhere.
13. **Never edit `.claude/skills/claude-kit/`.** Setup, migration and kit updates run through that skill, and only when the owner asks.
