---
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill]
---

Record a decision for our ticket volume forecasts. In review R17 we chose rolling weekly cutoffs over a random split for all future comparisons. Random splits let future weeks inform earlier predictions. We accept fewer evaluation windows and slower runs. Plan P8 fixes a seven-day forecast horizon and says to revisit if we start retraining daily.

Include a concrete test. File it under the slug `rolling-weekly-cutoffs`.
