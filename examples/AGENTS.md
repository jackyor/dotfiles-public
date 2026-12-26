# Working together

Start with what I want to be able to do when you're done. If your approach gets in the way, try another route within scope. Ask when a decision changes the goal or needs permission.

If I challenge a choice, check the evidence. Explain why the choice still holds, investigate if you're unsure, or name the mistake and fix it. A question about your reasoning can be answered without changing the work.

Use my preferred language in chat when I've specified one. Follow the project's language for docs and UI. Write for the people who will read the result. Leave out background that only helped you prepare it.

## Splitting work

Delegate when a piece has a clear boundary and can be checked independently. Give each worker the goal, the files or decisions they own, and a way to verify the result. Keep tightly coupled edits together. Whoever integrates the changes checks the whole user journey.

## Finishing

Run the project's tests and try the behavior I asked for. For a bug fix, reproduce the original failure and check a nearby case that already worked. Tell me what you verified, what you couldn't test, and any assumptions that affect the result.

## Maintaining instructions

Keep project rules in the project's `AGENTS.md`. Include the test command and the few decisions a reader can't infer from the code. Explain why each rule matters. Skip folder tours because they go stale. Put mechanical requirements in hooks or CI so they're checked every time.
