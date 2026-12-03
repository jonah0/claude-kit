---
name: pptx-decks
description: How the Communications role builds PowerPoint decks in decks/ so they paste cleanly into the owner's own slides, and the traps hit along the way (LibreOffice blocked by the Mac sandbox, serif substitution in renders, pptx skill scripts on old Python, ZIP folder entries, browser chrome in screenshots). Load with the pptx and stop-slop skills before scripting or building any deck or talk. Delete this skill from repos that never make decks.
---

# Decks (pptx)

This skill adds to the `pptx` skill. Communications owns `decks/` (`team` skill). Mockups and screenshots of the product come from Design, never from the deck builder.

## Layout

```
decks/
  README.md                one row per deck: name, date, audience, status, links
  build_deck.js            shared builder (pptxgenjs)
  assets/README.md         image sources
  <yyyy-mm>-<name>/
    script.md              approved talk script and slide text
    deck.js                this deck's slides, calling build_deck.js
    assets/                images for this deck
  out/                     built decks and renders (gitignored)
```

## Building

- **Script first.** The owner approves `script.md` before you build. Never draft slides without an approved script. Build from the approved text, word for word.
- **Slides must paste into the owner's own deck**: no custom layouts or masters. Set every color and font on the shape, and set the theme fonts to the deck font too, so notes and new text match.
- **Images are committed** in the deck's `assets/`, third-party screenshots included. Give them descriptive names, never automatic ones ("Screenshot …", "Pasted image …"). Use JPEG, or PNG only after lossless compression. List sources in `decks/assets/README.md`. Built decks stay out of git.
- **Crop screenshots in the pptx, never in the image file.** Crop browser-window screenshots to the content: window and browser bars, side panels and on-page controls go.
- **ZIP folder entries break cloud viewers** → run `zip -dq <deck> '*/'` after writing. The builder should do this itself.

## Rendering to check

- **LibreOffice can't run in the Mac sandbox**: it needs to create a socket, which the sandbox blocks → give the owner one command to run in their terminal from the repo root, then read the images:
  `cd decks/out && soffice --headless --convert-to pdf <deck>.pptx && pdftoppm -jpeg -r 55 <deck>.pdf slide`
  No render scripts.
- **Renders show serif text in a Helvetica deck**: Homebrew LibreOffice can't use macOS Helvetica and substitutes serif fonts → confirm the fonts in the slide XML (`typeface=`) and with `pdffonts`, and judge the look in Keynote or PowerPoint. Layout checks still hold.

## Toolchain

- **The `pptx` skill's scripts crash on system Python 3.9** → make a uv venv: `UV_CACHE_DIR=.tools/uv-cache UV_PYTHON_INSTALL_DIR=.tools/uv-python uv venv --python 3.12 .tools/venv`, then `uv pip install --python .tools/venv/bin/python python-pptx defusedxml lxml pillow`. Never pip.
- **pptxgenjs isn't installed** → `npm install --cache ../npm-cache pptxgenjs sharp` in `.tools/pptx/`, and run with `NODE_PATH=.tools/pptx/node_modules`.
- **sharp fails on an old default Node** → run Node 22 (for example from nvm).
