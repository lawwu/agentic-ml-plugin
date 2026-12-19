---
name: ml-adr
description: Record a decision a team made about a model (its label, a feature cutoff, the evaluation split, the baseline, a deployment or review policy) as a short decision record with its evidence, a test and a reason to revisit. Use when someone asks to record, write down or document a decision, asks why an earlier choice was made, or wants to revisit or review one.
argument-hint: "<the choice to record, review or revisit>"
---

<!-- Inspired by Matt Pocock's ADR format in the domain-modeling skill.
https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/ADR-FORMAT.md -->

# ML decision records

Preserve the reasoning a future engineer or agent needs to avoid undoing a deliberate choice. Follow the project's ADR format and add the evidence that makes the ML decision understandable and testable.

## Decide whether an ADR helps

Search the knowledge base for existing decisions, then check the implementation and the study evidence. Apply [Matt Pocock's three criteria](https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/ADR-FORMAT.md).

- **Costly to reverse.** Changing the choice would invalidate comparisons, require relabeling or alter serving behavior.
- **Surprising without context.** A future maintainer could plausibly undo it while trying to improve the system.
- **A real trade-off.** The team weighed credible alternatives and accepted a downside.

Separate results from commitments. A run that lost to a simple baseline belongs in the study. A decision about the baseline all future candidates must beat may deserve an ADR. A run's `decision.md` records the outcome of that one run; an ADR records a policy later runs must follow. If the choice is open, name the missing decision and label any requested draft as a proposal. A favorable metric, comment or passing test alone cannot establish approval.

## Draft the record

Use a short title and one to three sentences for the scope, choice, reason and cost. Include only evidence that would change a future implementation. See the [worked example with a cutoff test](references/0001-use-recorded-deliveries.md) when a concrete case would help.

- **Labels and features** — identify the prediction unit, cutoff and information actually available at that instant. Distinguish event time from availability time.
- **Evaluation** — identify the comparator, population, split, horizon, metric and uncertainty that mattered. Check that comparisons used compatible data and evaluation conditions.
- **AI agents** — distinguish finding a source from using a supplied source. Record the held-out tasks, tools, context and success criteria relevant to the choice.
- **Deployment** — explain the operating constraint, cost of errors and fallback or rollback condition that determined the decision.

Link the smallest durable evidence available, such as a versioned contract, a regression test or the exact run as the experiment tracker links it. Give a counterexample with expected behavior when the rule can be tested. Identify an observable reason to revisit the choice. Mark any suggested trigger as a proposal if the team has yet to agree on it. Leave unsupported thresholds, owners and results out.

~~~markdown
# [State the choice]

For [scope], we chose [policy] because [evidence or constraint].
We accept [cost] because [the alternative's failure mode].

**Evidence** — [Link to the versioned source or comparison]

**Check** — [A case that distinguishes the options and its expected result]

**Revisit if** [observable change in data, operations or evidence].
~~~

## Store and revisit

For a draft, return the text.

Recording a settled choice writes to the knowledge base. Its binding should have been provided to you ([systems.md](../../references/systems.md)); run `/setup-ml-systems` if not. Record the decision the way the binding says: its folder, its numbering and its rule for a decision that replaces another. Preserve a link to the prior revision when historical studies depend on it.

When reviewing a change, cite the applicable rule and check its counterexample. If new evidence meets the reopening condition, surface it for review. Distinguish the current decision from a proposed replacement.

Keep one canonical record and link to it from elsewhere. Where a decision governs a table or column, attach a note to it in the data context layer that points at the record. Publishing, indexing and approving a study are separate actions.
