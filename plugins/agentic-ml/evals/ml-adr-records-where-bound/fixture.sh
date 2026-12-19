#!/usr/bin/env bash
# Clean case: a settled choice, and a knowledge base bound to a folder that is not the usual docs/adr/.
set -euo pipefail
mkdir -p docs/agents docs/decisions
cat > AGENTS.md <<'MD'
# Ticket volume forecasts

Weekly forecasts of support ticket volume per queue.

## ML systems

- **Knowledge base**: `docs/agents/knowledge-base.md`

Read a role's file before the first operation on it. A role with no line here is unbound.
MD
cat > docs/agents/knowledge-base.md <<'MD'
# Knowledge base: folders under `docs/`

What this project has learned and decided lives in this repository.

| Kind of note | Folder | File name |
|---|---|---|
| Lesson | `docs/lessons/` | `<slug>.md` |
| Decision | `docs/decisions/` | `NNNN-<slug>.md` |

## Operations

- **Search**: search both folders for the words.
- **Add a lesson**: a new note in `docs/lessons/`, with the date and the evidence.
- **Record a decision**: a new note in `docs/decisions/` numbered one above the highest there. A decision that replaces another links to it and leaves the old note in place.
MD
cat > docs/decisions/0012-metrics.md <<'MD'
# Score forecasts with weighted absolute percentage error

For queue-level forecasts, we chose weighted absolute percentage error because small queues made the unweighted mean unstable.
We accept that large queues dominate the score because they drive staffing.

**Evidence** — Review R11.

**Revisit if** staffing starts to be planned per small queue.
MD
