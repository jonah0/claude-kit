---
name: debugging
description: Hard-won debugging and verification habits (read the platform source, test on the owner's device, measure before fixing, grep logs for FATAL, look at screenshots, fake clocks in tests). Load when a bug or test failure resists the first fix, before blaming infrastructure or recent changes, or when deciding how to verify a fix.
---

# Debugging

- For new or undocumented behavior, read the platform's source, not blogs.
- Research and test on the owner's device and OS first. Changes to feel (haptics, sound, motion) need the real device. Ask which platform before changing several.
- Get the exact device, settings and state before you blame recent changes.
- Measure before you fix: a before/after table, the suspects you ruled out, and every process, not just the main thread.
- Grep logs for `FATAL` before you blame the infrastructure.
- Look at the screenshots yourself: a page can pass every assertion and still read wrong, such as a broken plural.
- Drive time in tests with a manual clock, never with real waits.
- Run the single test you're working on; run the full suite once, before merging.
- Too broad allow rules (`WebFetch` for any URL, a whole MCP server) → scope WebFetch to domains, allow single MCP tools. Audit vendored scripts: they once ran `npm install -g` unpinned on the owner's machine.
