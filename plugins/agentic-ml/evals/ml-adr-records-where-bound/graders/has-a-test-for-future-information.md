---
type: llm
focus: { source: file, path: docs/decisions/0013-rolling-weekly-cutoffs.md }
weight: 2
---

This is a decision record about how forecasts are split for evaluation.

PASS if the record gives a concrete case, with weeks or dates, in which a random split would let a later week inform an earlier prediction, and says what the rolling weekly cutoff does with that case.
FAIL if the record states the policy with no such case.
