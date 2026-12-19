# Data context layer: Markdown notes per table

What is known about this repository's data lives in `docs/data/`, one file per table, named by the table's qualified name: `docs/data/<database>.<schema>.<table>.md`.

Each file has four headings: `## Columns`, `## Warnings`, `## Joins` and `## Used by`.

## Operations

- **Find data**: search `docs/data/` for the name or phrase, file names first.
- **Read warnings**: the `## Warnings` section of the table's file. A warning that names a column applies when the query reads that column.
- **Read joins**: the `## Joins` section, which lists the key columns, the date the join was measured and whether it multiplied rows.
- **See users**: the `## Used by` section.
- **Record use**: add a line to `## Used by` with the project, the columns it reads and what for.
- **Attach a note**: add a dated line to `## Warnings` or `## Joins` with the evidence, or a link to the lesson in the knowledge base.

A table with no file has no recorded warnings. That is an absence of notes, never evidence that a query is correct.
