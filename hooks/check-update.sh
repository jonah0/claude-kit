#!/bin/bash
# claude-kit update check, run at session start. Prints at most two lines; changes nothing.
# Works with macOS bash 3.2. Silent on any error.
root="${CLAUDE_PROJECT_DIR:-.}"
skill="$root/.claude/skills/claude-kit/SKILL.md"
[ -f "$skill" ] || exit 0

field() { sed -n "s/^  $1: *//p" "$skill" | head -n 1; }
installed=$(field version)
source_url=$(field source)
applied=$(head -n 1 "$root/.claude/claude-kit-applied" 2>/dev/null)

# Prints the higher of two x.y.z versions.
newer() { printf '%s\n%s\n' "$1" "$2" | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1; }

if [ -z "$applied" ]; then
  echo "claude-kit $installed is installed but was never applied: ask Claude to set up or migrate with claude-kit."
elif [ "$applied" != "$installed" ] && [ "$(newer "$applied" "$installed")" = "$installed" ]; then
  echo "claude-kit $installed is installed but $applied is applied: ask Claude to apply the claude-kit update."
fi

# Newer release on the kit repo: at most once a day.
case "$source_url" in *"<"*|"") exit 0 ;; esac
stamp="$root/.tools/claude-kit-last-check"
if [ -f "$stamp" ] && [ -z "$(find "$stamp" -mmin +1440 2>/dev/null)" ]; then exit 0; fi
mkdir -p "$root/.tools" 2>/dev/null && touch "$stamp" 2>/dev/null
latest=$(GIT_TERMINAL_PROMPT=0 git ls-remote --tags --refs "$source_url" 'v*' 2>/dev/null \
  | sed 's#.*refs/tags/v##' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)
if [ -n "$latest" ] && [ "$latest" != "$installed" ] && [ "$(newer "$installed" "$latest")" = "$latest" ]; then
  echo "claude-kit $latest is available (installed: $installed): ask Claude to update the claude-kit skill."
fi
exit 0
