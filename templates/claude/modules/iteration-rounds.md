# Iteration rounds (optional module)

Turn this on in [project.md](../project.md#modules-turned-on) when someone, usually Design, iterates on variants that the owner reviews and picks from. Every round is committed and never edited afterwards, so the repo keeps the full history. Keep that history small: commit **sources and small previews only, never full-size renders**.

## Terms

| Term | Meaning |
|---|---|
| Round `i` | One repo-wide cycle: input from the owner → variants → decision. Numbered across the whole repo. The lead hands out the next number. |
| Artifact | One distinct piece being iterated on (a screen, a component, a feature). Numbered across the repo. |
| Version `<artifact>.<round>.<variant>` | For example `3.12.2`: artifact 3, made in round 12, variant 2. Record which version each new one builds on. |

## A round

1. **Branch and draft PR**: get the round number from the lead. Open a draft PR at once on branch `round-<i>-<topic>` (opening it claims the number).
2. **Build** the variants side by side, as static pages ([files](#files)). Publish them for review as the project prefers (artifacts, a preview deploy), linking each picture to its page.
3. **Check** that every page re-renders the same as what you showed the owner ([rendering](#rendering)).
4. **Commit** each variant's page and preview, and update the folder README's two tables: **Artifacts** (number, name, latest version, link) and **Rounds** (number, date, versions, PR, decision). Check `git diff --stat origin/main` against the [budget](#size-budget) first.
5. **Present**: links, plus one plain line per variant on what it tries.
6. **Merge** the round, every time, and stop any servers you started.
7. **Next round**: restate the owner's feedback as a numbered list, get the owner's OK, then start round `i+1`. Spec changes go through the lead.

## Files

```
<prototypes>/
  README.md
  assets/                   shared and add-only: a new name per change
    kit-r12.js  kit-r12.css   round 12's tokens, components, screens
    font-<name>-<ver>.woff2   vendored font, so re-renders never drift
  03-checkout-form/
    03.12.01.html  03.12.01.webp
    03.14.01.html  03.14.01.webp   (built on 3.12.2)
    03.14-sheet.html               sheets: page only, no preview
```

- **A version is its page plus a 1× WebP preview** with the same name. The page is the source of truth. The preview lets GitHub and folder listings show the design without rendering it.
- **Pages load a shared kit, not a copy of it.** Each round adds its kit once (`assets/kit-r<i>.js`, `.css`) and its pages hold only what differs: about 20 KB a page instead of about 250 KB. A round that changes the kit adds a new kit file. It never edits an old one.
- **Never commit a full-size render (2× PNG) or a sheet image.** The [render tool](#rendering) re-creates any version's PNG from its page on demand, for close review, ports and slides.
- **Never edit a committed version, kit or asset.** A change is a new version or a new file name. Build scripts refuse to overwrite committed files, even with `--force`.
- One folder per artifact: `<nn>-<kebab-name>`. Zero-pad each part of a file name to two digits. In text, write versions plainly (`3.12.1`).
- No Git LFS.

## Size budget

| Item | Budget |
|---|---|
| Preview | about 60 KB: 1× (half of the 2× capture), WebP quality 85. Tall pages: cap the long side at about 1,600 px. |
| Page | under 50 KB once the kit is shared |
| Round | under 2 MB in total. More needs the lead's OK, with the reason in the PR. |
| Shared asset (data file, photo set) | crop to the scenario; over 5 MB needs the owner's OK |

Any image you must commit (a photo asset, a capture from a design tool) is compressed first: WebP or JPEG for photos, lossless PNG compression (oxipng) for everything else.

## Rendering

Previews and on-demand renders only work if a page always renders the same. The repo needs a small render tool before its first round:

- **A local server and a harness page** that loads a committed version, waits for fonts, images and layout to settle (render twice and compare), and saves a 2× PNG to a gitignored folder.
- **The capture frame in the page**: `<meta name="render-frame" content="390x844">`, so the tool doesn't need to guess the size.
- **A vendored font** that the harness swaps in, so a font update upstream can't change old renders.
- **A preview script** that turns a 2× PNG into the 1× WebP and never overwrites a committed preview.
- **Verify** a round by re-rendering it and comparing it with what you showed the owner. A version whose re-render isn't exact keeps its compressed PNG, and the README notes it.

## Approval

Only the owner's explicit approval wording ([owner](../rules/owner.md#approval)) finishes an item. Handoffs quote it.
