# Knowledge base: Quartz repository

The team's knowledge base is the Quartz repository `<repository address>`, checked out at `<local path>`. Its notes are under `content/`.

| Kind of note | Folder | File name |
|---|---|---|
| Standard | `content/<standards folder>/` | `<slug>.md` |
| Lesson | `content/<lessons folder>/` | `<slug>.md` |
| Decision | `content/<decisions folder>/` | `NNNN-<slug>.md` |

## Operations

- **Search**: search `<local path>/content/` for the words, and for the qualified name of any table or column involved. Pull the default branch first.
- **Read a standard**: the note in the standards folder. A standard outranks a lesson when they disagree; say so and name both.
- **Add a lesson**: a new note in the lessons folder with `title` and `type: Data lesson` in its frontmatter, on a branch.
- **Record a decision**: write it with the `ml-adr` skill, as a new note in the decisions folder, on a branch. Number it one above the highest number on any branch (`git ls-tree -r --name-only <branch> content/<decisions folder>/` for each branch in `git branch -a`), since another project may hold the next number on a branch not yet merged. A decision that replaces another links to it and leaves the old note in place.

Every change reaches the knowledge base through a pull request against `<repository address>`. Opening it is a `needs-approval` action. The site rebuilds on merge.
