---
name: web-hosting
description: Shipping a web app or PWA from this repo, with traps learned on Vercel (silent failed deploys from shallow clones, middleware 500s, builds on branches without the app, over-broad Git scopes) and phone caching (service workers, installed-app metadata). Load before changing hosting config, middleware, the service worker, or merging a web change. Delete this skill from repos with no hosted web app.
---

# Web hosting

The hosts and the check to run after each merge are listed in [project.md](../../project.md#hosts-and-deploys).

## Every change

- **Bump the service-worker version with every change**, or phones keep the old build.
- **Check the live deploy after every merge.** Hosts can fail quietly and keep serving the old site.
- **Run Playwright at phone and desktop sizes** before merging UI changes.
- **An installed web app's name, icon or theme is stuck** (it's set at install) → the owner reinstalls the app.

## Vercel traps

- **Deploys failed silently for days**: `ignoreCommand` exited 128 on a SHA missing from the shallow clone. Failed deploys never advance the SHA, so the old site kept serving → check with `git cat-file -e` first, and exit exactly 0 or 1.
- **Middleware returns 500 (`MIDDLEWARE_INVOCATION_FAILED`) on every path**: Vercel loads the middleware file unbundled, so package imports and extensionless relative imports fail at load → keep middleware self-contained, with no imports (continue with the header `x-middleware-next: 1`). After merging, curl the live site and check the expected status (for a password-protected site, a 401 with `WWW-Authenticate`).
- **A build failed on a branch without the app**: Vercel builds every pushed branch from the app's root folder → give such branches their own `vercel.json` there with `"ignoreCommand": "exit 0"`.
- **The host can read the whole monorepo**: its Git app scopes are broad, and "include files outside root" is on by default → turn it off and narrow the scopes. Fallback: deploy from a path-filtered Actions workflow.
