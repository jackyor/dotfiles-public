# Experiment record

This condensed [adaptation](source.md) describes what to retain in an existing runner. Keep only data permitted for the experiment. Exclude credentials and use secure references for sensitive inputs.

- **Run.** Save the target metric and guardrails, hard limits, case IDs and roles, original labels and approved corrections, scoring version, model settings and resume command.
- **Variant.** Save the parent, exact prompt and diff, hypothesis, examples policy and outcome. Keep rejected trials so the next run can avoid repeating them.
- **Call.** Record the case, variant, attempt, returned model, output, usage, timing and error or retry status as each call completes. Derive the score and any cited explanation from that same call.
- **Comparison.** Record denominators, missing calls, refusals, gains and losses by case, plus relevant group results. Mark missing cost data as unknown. Save the selected version and stop reason.

On resume, reuse successful calls only when the complete model input and settings match. Keep transient retries separate from planned repetitions. A changed reference label requires rescoring the original response. A changed prompt requires fresh inference.
