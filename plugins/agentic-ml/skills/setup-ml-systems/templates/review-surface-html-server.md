# Review surface: HTML Server

Pages for review are published to [HTML Server](https://github.com/lawwu/html-server) at `<server address>`, in the folder `<folder>`. Use its MCP tools when they are connected. The `html-server` command line does the same from a shell.

## Operations

- **Publish**: `publish_page` with the page's name under `<folder>` and its HTML (`html-server put <file> "<what changed>" --folder <folder> --private`). A new page is private, or visible to the folder's team; leave `public` unset. To publish a new version, call `get_page` first and pass its `base_version` and exact name.
- **Request review**: `set_collaborator` with the reviewer's account and the role `commenter` (`html-server collaborators set <name> <user> commenter`). The page then appears under the reviewer's **Needs my review**. Give the user the Review address, `<server address>/review/<name>`, to pass on.
- **Read comments**: `get_open_feedback` for unresolved threads on the page, `list_comments` for the whole discussion (`html-server comments ls <name> --json`).
- **Record sign-off**: the reviewer marks the current version reviewed (**Mark reviewed**, or `mark_reviewed` from their own session). A new version needs a new review. The server does not tell the owner who marked which version, so take the sign-off from the reviewer's comment or message, then copy the reviewer, the version and the time into the run's `review/responses.jsonl`.

Publishing and inviting a reviewer are `needs-approval` actions. A request such as "get this page to Priya" approves both. Making a page public is the user's own step.
