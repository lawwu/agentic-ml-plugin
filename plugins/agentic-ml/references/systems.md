# ML Systems

Skills name a **role**, never a product. A **binding** is a short file in the user's repository that says which system fills a role there and how each of the role's operations is done.

## Roles and operations

| Role | Binding | Operations |
|---|---|---|
| Data context layer | `docs/agents/data-context.md` | find data, read warnings, read joins, see users, record use, attach a note |
| Experiment tracker | `docs/agents/experiment-tracker.md` | log a run, find the baseline, find the champion, compare runs, link a run |
| Knowledge base | `docs/agents/knowledge-base.md` | search, read a standard, add a lesson, record a decision |
| Review surface | `docs/agents/review-surface.md` | publish, request review, read comments, record sign-off |

A skill asks for an operation by these names ("find the baseline in the experiment tracker"). The binding turns the name into a command, a tool call or a file path.

## Find a binding

The repository's `CLAUDE.md` or `AGENTS.md` carries an `## ML systems` block that lists each bound role and the path of its binding. Read a role's binding before the first operation on that role, and do the operation the way the binding says. A line marked `(shared, owned by …)` points at a binding another team owns: use it as it is, and take changes to its owner. A role the block leaves out is **unbound**.

`/setup-ml-systems` writes the block and the bindings.

## When a role is unbound

- A skill with a **hard dependency** on the role stops and tells the user to run `/setup-ml-systems`. Its output would land in the wrong place, so a guess is worse than a stop.
- A skill with a **soft dependency** skips the operation and carries on. The run's own artifacts in `<out-dir>` stay the record.

Each skill says which it is where it asks for the operation.

## What a binding grants

A binding says where and how. Approval rules stay as they are: writing to a shared catalog, registering or promoting a model version, publishing outside the repository and opening a pull request are `needs-approval` actions, whatever the binding says.
