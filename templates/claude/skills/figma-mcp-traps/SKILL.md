---
name: figma-mcp-traps
description: Hard-won rules for the Figma MCP server (call budget, rollbacks, duplicate frames, dropped connector) and for HTML-to-Figma captures (lost labels, halos, dashes, zoom, iframe widths). Load BEFORE the first Figma MCP tool call in a session (any mcp__…figma… tool, such as use_figma, get_design_context, get_screenshot, get_metadata, generate_figma_design), alongside the Figma plugin's own skills such as figma-use. Delete this skill from repos that never touch Figma.
---

# Figma MCP traps

This skill adds to the Figma plugin's skills (such as `figma-use`). It doesn't replace them. Each entry has the form **Symptom**: cause → fix.

## Calls and sessions

- **A permission prompt on every call (cloud), even with allow rules**: some organizations block auto mode for Figma, and the repo can't override that. Approving one call doesn't cover the next → plan the call budget before you start: one discovery read, a few large write batches, and screenshots only at checkpoints. Prefer porting from a local session, where the owner can allow Figma calls once.
- **A failed call wasted an approval**: any thrown error rolls back the whole call → validate node IDs up front, wrap each frame in try/catch, and return errors as JSON instead of throwing.
- **A retried batch duplicated frames**: nodes from the failed attempt survived → tag every node you create (`setSharedPluginData("<repo>", "owner", "<session>")`; `setPluginData` isn't available in `use_figma`), and at the start of each batch delete your own tagged nodes. If shared plugin data fails, prefix node names with `<repo>-<session>-` instead.
- **Figma stopped responding for days**: a container restart dropped the connector → keep the current plan in the GitHub issue, so a fresh session can resume once Figma is back.
- **Locally**: use small calls and check a screenshot after each one.

## HTML capture (`generate_figma_design`)

- **The capture times out ("Try keeping this tab in the foreground")**: the browser pane runs hidden while the session isn't on screen → call `window.figma.captureForDesign` from `javascript_tool`, keep it awaiting for about 40 s, then check the result.
- **A large capture is stuck "processing"** (thousands of layers): resubmit it as a fresh capture ID from the top-level tab. A stuck capture can land later as an extra "Container …" frame. Delete that frame.
- **Captured frames came out narrower**: pages captured inside iframes (a gallery, say) lay out at the iframe's width → capture one page per browser tab.
- **Zoomed specimens came in at card size**: the capture ignores CSS `zoom` → rebuild the specimen as a scaled copy of the card-size version.
- **SVG labels went missing**: the capture drops SVG text styled only by CSS → put the styles inline on the SVG text before capturing, or re-add the labels as text layers.
- **Text halos look smudged or vanished**: `paint-order: stroke` comes in as a center stroke over the glyphs, and `-webkit-text-stroke` is dropped → set the stroke to outside at half the weight, bound to the halo color.
- **Halos ate into shapes**: SVG strokes drawn behind the fill come in as center strokes on top of it → set them to outside at half the weight.
- **Dotted paths came out solid**: the capture drops `stroke-dasharray` → re-add the dashes in Figma. For dots, use a dash of 0.01 (exactly 0 draws short dashes).
- **Times lost tabular figures**: `font-variant-numeric: tabular-nums` is dropped, and the plugin API can't set it → note it on the port issue. The owner turns on "Tabular figures" by hand.
- **`aria-label` didn't name the layer** → rename layers after the capture.

## Variables and components

- **Bound colors turned translucent overlays opaque**: `setBoundVariableForPaint` resets the paint's opacity to 1 → bind only opaque paints, or restore `opacity` afterwards.
- Map CSS tokens to Figma variables and repeated parts to components. Don't flatten them into plain layers.
- Verify each frame with a Figma screenshot next to a full-size render of the source. Text may wrap a little differently. Fix every other difference.
