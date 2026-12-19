# Data context layer: Open Data Context Layer

The catalog for this repository is [Open Data Context Layer](https://github.com/lawwu/open-data-context-layer) at `<server address, "the database in $ODCL_DATABASE_URL", or "the catalog the odcl MCP tools are connected to">`. This repository's project in the catalog is `project:<name>`.

Use the catalog's MCP tools when they are connected. The `odcl` command line does the same from a shell.

## Operations

- **Find data**: `find_data` with a name or phrase (`odcl find <words>`). A result opens with `traps`: what looks right about the data and is not. Read them before choosing a table.
- **Read warnings**: `get_entry` for the table and for every column the query reads, including filter, grouping and join keys. Each trap names the page that explains it (`document`) and the entry it was said of (`on`), which can be one of the table's columns. To read the page's other claims, call `documents_for` on that `on` entry.
- **Read joins**: `joins_for`. It lists the joins that fail before the joins that were measured to work.
- **See users**: `used_by` on a table or column (`odcl used-by <column>`). `project_uses` says what one project reads (`odcl uses <project> --upstream`).
- **Record use**: `register_project` once, then `record_use` for each table or column the model reads, with what it is used for (`odcl use <project> <column> --for "training feature"`). It needs a server started with `--allow-writes` and an editor's token.
- **Attach a note**: write the note in the knowledge base with frontmatter that names the exact registered keys. The catalog reads it on its next document import. `odcl import --docs <file> --dry-run` checks the keys and headings first.

```markdown
---
title: Count invoices by tenant and invoice ID
odcl:
  kind: finding
  describes:
    - key: table:demo.billing.invoice_lines
      kind: trap
      section: grain
      says: "Each row is a line. Count distinct (tenant_id, invoice_id) pairs to count invoices."
---

## Grain

The evidence for the claim, under the heading `section` names.
```

Where one definition is deployed for many tenants, pass `tenant` to read it for one of them.
