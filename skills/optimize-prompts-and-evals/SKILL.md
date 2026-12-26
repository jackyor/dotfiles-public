---
name: optimize-prompts-and-evals
description: Tune a prompt or another selected model input against a fixed evaluation. Use for bounded experiments on recall, quality, cost or latency.
---

# Optimize prompts and evals

Adapted and condensed from Anthropic's *Hill-Climbing on an Eval* for use with an existing evaluation runner. See [source and changes](references/source.md) and the [Apache 2.0 license](LICENSE.txt).

## Make the baseline reproducible

State the objective, guardrails, allowed edits, cases, final comparison and hard limits on rounds, time or spend. Use the existing runner and [record enough to resume](references/experiment-record.md). Reserve budget for the final comparison.

Check that an edit reaches the model request and that reference labels stay out of it. Recompute the baseline from saved case results. Freeze cases, examples, retrieval, model settings, repetitions and scoring except for the input explicitly under test.

Keep untouched cases for final evaluation where available. A fresh split of previously inspected cases still counts as development data. Flag disputed labels. Preserve originals and rescore saved outputs with approved corrections.

## Run a bounded experiment

1. Read failures alongside similar passes. Separate ambiguous instructions from missing evidence, refusals, grading problems and failed calls.
2. Test one explanation with a small general edit. Keep case names, answer lists and exceptions tailored to the test set out of the prompt.
3. Run the same cases. Compare outcomes by case and count recoveries and regressions. A gain of two passes could mean five recoveries and three regressions. Inspect both groups.
4. Keep the best supported version as the next starting point. Prefer the simpler prompt on a tie. Stop at the first hard limit, a plateau, or when further progress requires changes outside scope.

For recall tuning, rerun **every positive**, including earlier passes. Report false negatives, recall and coverage. Freeze the candidate before testing on the full set with negatives so you can also measure false positives and precision. Report incomplete calls separately.

## Report the decision

Compare the baseline and selected prompt under matching conditions. Include the exact edits, trade-offs, remaining failure types and any limits on comparability. Repeating a case helps estimate variability but adds no new cases. Keep the baseline if the evidence is inconclusive. Deploy only when the user has authorized it.
