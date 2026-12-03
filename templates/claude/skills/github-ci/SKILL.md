---
name: github-ci
description: What CI runs and when, how to keep GitHub Actions minutes low (heavy jobs by label, one per release), how releases and release notes work, and how to wait for CI without polling (PR subscriptions, notify jobs, the safety-net wakeup). Load before adding a job-trigger label, dispatching a workflow, merging and waiting on checks, or debugging a missing CI result.
---

# GitHub CI

Private-repo minutes bill the owner, and heavy jobs (emulators, macOS, long browser suites) can burn a month's budget in days. The repo's jobs and labels are in [project.md](../../project.md#ci). Building workflows: the path-scoped rule `ci-workflows.md` loads under `.github/`.

## What runs

- **`main` push**: build, fast tests, release. No heavy jobs.
- **PR**: nothing, unless labeled for one heavy job.
- **`workflow_dispatch`**: heavy jobs chosen by hand. Performance suites need the lead's go-ahead.
- **At most one heavy run per release**, only the job you need, after the full local suite passes.
- **Add a job-trigger label on its own, last.** Two labels in one call start two runs, and the skipped run can cancel the other's `notify`.
- **Sessions can't see billing.** A run still queued after a fresh commit means minutes are being spent: stop and ask the owner.

## Releases

CI publishes them (sessions can't). Every green `main` build gets a numbered release and refreshes a rolling `latest` release, the owner's stable download link. Release notes group by the type of the issue each PR closes: Bug → Fixes, Feature → New, Task → Changes. A PR closing nothing groups by label: `enhancement` → Changes, `documentation` → Docs, else Other.

## Waiting for CI

After opening a PR, subscribe to its activity (cloud: `subscribe_pr_activity`; desktop: the PR monitor) and end the turn. What wakes you: failed checks, comments made with the workflow token, an all-green check suite. Passing checks, your own comments and `main` pushes without a PR don't. So:

- **Every workflow ends with a `notify` job** that comments the result using `GITHUB_TOKEN`. On `main`, it comments on the merged PR with the release link.
- **Merging unsubscribes you.** Subscribe again to the merged PR, end the turn, unsubscribe once the result arrives.
- One safety-net wakeup of about 50 minutes. No short checks.
- **A rerun stuck in "queued"** → push a fresh commit.
