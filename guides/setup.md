# Setup

For a repo with no Claude process yet, or one that doesn't exist yet. A repo that already has `CLAUDE.md`, `.claude/rules/` or similar: use [migrate](migrate.md) instead.

## A. No GitHub repo yet

Owner steps, one at a time, each as a paste-ready command or click-by-click list. Fill in every `<…>` in the commands before giving them to the owner.

1. **Create the repo**, private:
   ```bash
   gh repo create <owner>/<repo> --private --clone && cd <repo>
   ```
2. **Install this skill** into it: copy this skill's folder to `.claude/skills/claude-kit/`, unchanged ([update-skill](update-skill.md#getting-a-version) has the command).

Then continue with B.

## B. Set up the process

1. **Ask the owner, in one batch:** what the product is, one sentence; the areas (folders) and who writes each; area labels; CI jobs; hosts; which specialist skills to keep (`figma-mcp-traps`, `android`, `pptx-decks`, `web-hosting`) and whether to turn on the iteration-rounds module.
2. **Impact report:** list every file you'll add. Wait for the OK.
3. **Copy the templates** on a branch:
   - `templates/claude/*` → `.claude/`, with `CLAUDE.md.template` → `.claude/CLAUDE.md`. Leave out the specialist skills the owner dropped.
   - `templates/doc/` → `doc/`.
   - `templates/gitignore.txt` → append to `.gitignore`, skipping lines already there.
4. **Fill in** `.claude/project.md` from the owner's answers. Delete rows that don't apply.
5. **Record the version:** write this skill's version as the only line of `.claude/claude-kit-applied`.
6. **Check the size** ([budget](../SKILL.md#size-budget)) and open the PR.
7. **Owner steps** that only the owner can do, as one batched list with commands:
   - **Repo-only token**: https://github.com/settings/personal-access-tokens/new → Only select repositories → this repo; Contents, Issues, Pull requests, Workflows: Read and write; Actions: Read-only. (Add the kit's repo with Contents: Read-only if Claude should fetch kit updates itself.)
   - **Log `gh` in with it, in its own folder**:
     ```bash
     mkdir -p ~/.config/github/<repo> && GH_CONFIG_DIR=~/.config/github/<repo> gh auth login
     ```
   - **Signing key** (optional):
     ```bash
     ssh-keygen -t ed25519 -N "" -f ~/.config/github/<repo>/signing_key
     ```
     then add the `.pub` file at https://github.com/settings/ssh/new as a **Signing Key**. Without it, set `GIT_CONFIG_COUNT` to `2` and drop keys 2 and 3 in the next step.
   - **Local settings** from the example:
     ```bash
     sed -e "s#/Users/<you>#$HOME#g" -e "s#<repo>#<repo-name>#g" .claude/settings.local.example.json > .claude/settings.local.json
     ```
   - **Commit email privacy**: at https://github.com/settings/emails tick **Keep my email addresses private** and **Block command line pushes that expose my email**, then:
     ```bash
     git config user.name "<github-username>" && git config user.email "<id>+<github-username>@users.noreply.github.com"
     ```
   - **Labels**:
     ```bash
     export GH_CONFIG_DIR=~/.config/github/<repo>
     gh label create idea          --force --color F2CC60 --description "Unscoped idea or aside"
     gh label create decision      --force --color 8250DF --description "Choice to make or record"
     gh label create enhancement   --force --color 1F883D --description "PR kind: improvement, closes no issue"
     gh label create documentation --force --color 0969DA --description "PR kind: docs only"
     gh label create wontfix       --force --color 8C959F --description "Closed without doing"
     ```
     plus one line per area label, each its own color (for example `web` `1B7C83`, `android` `3DDC84`, `design` `BF3989`). Delete GitHub's default labels the repo won't use under **Issues → Labels**.
   - **Issue types**: account (or org) **Settings → Planning → Issue types** has Bug, Task and Feature. Once per account.
   - **Board** (optional): **Projects → New project → Board**, linked to the repo, with the built-in workflows _Auto-add_, _Item closed_, _Pull request merged_.
8. After the owner's steps, confirm `gh` works with the repo token, then merge.
