# Knowledge base: folders under `docs/`

What this project has learned and decided lives in this repository.

| Kind of note | Folder | File name |
|---|---|---|
| Standard | `docs/standards/` | `<slug>.md` |
| Lesson | `docs/lessons/` | `<slug>.md` |
| Decision | `docs/adr/` | `NNNN-<slug>.md` |

## Operations

- **Search**: search the three folders for the words, and for the qualified name of any table or column involved.
- **Read a standard**: the note in `docs/standards/`. A standard outranks a lesson when they disagree; say so and name both.
- **Add a lesson**: a new note in `docs/lessons/`, with the date and the evidence.
- **Record a decision**: write it with the `ml-adr` skill, as a new note in `docs/adr/` numbered one above the highest there. A decision that replaces another links to it and leaves the old note in place.
