# Review surface: pages in the run folder

Pages for review stay on this machine, in `<out-dir>/review/` of the run they describe.

## Operations

- **Publish**: the page's path is its address. Give the user the path to open.
- **Request review**: ask the user in the conversation, with the page's path and the judgments it asks for.
- **Read comments**: the user's replies in the conversation.
- **Record sign-off**: append the reviewer's words, their name, the time and the page's sha256 to `<out-dir>/review/responses.jsonl`, one line per claim.
