---
name: html-ui-preferences
description: Review or edit interface copy, text-adjacent icons and new-tab links, or prepare clickable comparisons for UI and navigation decisions.
---

# HTML and UI Preferences

Apply only the sections relevant to the request. Keep a copy edit within the existing design.

## Read the whole state

Delete before rewriting. Clarify before shortening. Read the heading, value, hint and action together. Remove a hint that only repeats the label, including its unused container. Move rare failure guidance into the state where someone can act on it.

A button labeled “Export CSV” usually needs no “Click to export a CSV” hint. Keep “Only the current page will be exported” if that's how the product works. It changes the decision.

Preserve accessible names, consequences, limits, units, consent and required notices. Give errors a next step the product supports. For a review, list only needed changes with the location, original text, replacement or cut, and reason.

## Check the rendered details

For an SVG alongside text, try a block size of `1cap` and an automatic inline size so the icon follows the font's capital height. Preserve the viewBox and aspect ratio. Start with baseline alignment and inspect the actual font at different sizes.

For a text link that already opens a new tab, check for an existing cue before adding a small ↗. Keep the behavior clear to screen reader users. Check links containing markup, wrapping, keyboard focus and the accessible name. Leave the tab behavior unchanged.

## Compare like with like

When a decision needs a preview, link to the original and proposal with the same content, query and selection. Prefer stable revision URLs. Mark any link that follows the latest build. Open each link and follow the next navigation step to verify it stays on that version.

Reuse available previews within the user's authorization. If one is unavailable, explain which part of the comparison remains unverified.
