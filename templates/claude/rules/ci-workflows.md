---
paths:
  - ".github/**"
---

# Building CI workflows

This file covers implementation only. What CI runs and when is in the `github-ci` skill.

## Efficiency

- Use per-app path filters and `concurrency`, and cancel superseded runs on the same ref.
- **Skip work already done**: skip a run if the app folder's tree SHA and the workflow's blob SHA have already passed. Commit SHAs change on rebases and docs-only commits, so they don't work for this. `main` still builds and releases every time.
- **Artifacts**: set `retention-days: 7`, and keep heavy traces opt-in with a 1-day retention. The 90-day default bills storage. Release assets are free.

## Permissions

`contents: read` globally. `contents: write` only for the release step. `pull-requests: read` and `issues: read` for release notes. `pull-requests: write` only for `notify`.

## Releases

- Tag `<app>-v0.1.<run_number>`, then refresh the rolling `latest` release.
- Release notes: one line per merged PR, its title, grouped by the type of the issue it closes (GraphQL `closingIssuesReferences` works in Actions), otherwise by label. Empty notes mean the token lacks `pull-requests: read` or `issues: read`. The notes script must never fail the release.

## Notify job

The last job of every workflow. It's what wakes sessions (see the `github-ci` skill).

```yaml
notify:
  needs: [build]                       # every other job
  if: always() && !cancelled()
  runs-on: ubuntu-latest
  permissions: { pull-requests: write, contents: read }
  steps:
    - env: { GH_TOKEN: "${{ github.token }}" }   # workflow token, never a user token
      run: |
        # PR run: comment each job's result on the PR.
        # main run: find the merged PR with
        #   gh api repos/$GITHUB_REPOSITORY/commits/$GITHUB_SHA/pulls
        # and comment each job's result plus the release link.
```
