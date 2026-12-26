---
name: agent-experience
description: Review or improve how agents find, read and use public records, downloads and API documentation. Invoke explicitly with a public starting URL and a task.
---

# Agent Experience

Pick a question with a verifiable answer. For example, can an agent start at the catalog, find the latest monthly figures, download the right CSV and cite the record that explains its units?

Walk the route with ordinary HTTP requests. Follow links and documented search parameters visible in the responses. Save the first step that required a guess. A route you know from the source code can be invisible to a visitor.

## Fix the first gap

- **Discovery.** Make the main route usable without JavaScript. Link to the catalog or describe the search method, URL pattern and a working query. Add a small `llms.txt` only if it shortens a real journey.
- **Search.** Try an exact title, a broad phrase and a plausible miss. Check whether the primary record appears before derivative files. Reuse existing search and return a bounded list with enough context to choose. Collect misses before expanding the index.
- **Reading.** Keep the scope, date, language and canonical source with the answer. If a compact Markdown or JSON view helps, generate it from the same record so corrections propagate.
- **Action.** Link directly to the file or documented API operation. Check what the response actually contains. Report discrepancies between publisher metadata and the observed resource.

For a review, show the failing route and the smallest useful fix. For an implementation, repeat the journey from the original URL and try a nearby query. Confirm the answer and citation first. Compare requests or bytes if relevant. Report token counts only when measured.
