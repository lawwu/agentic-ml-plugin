# Review surface: pull requests

Pages and records for review are committed under `<folder in this repository>` and reviewed in a pull request against `<default branch>`.

## Operations

- **Publish**: commit the page or record under `<folder in this repository>` on a branch, then `gh pr create`. The description names the decision the reviewer is asked for and links the page.
- **Request review**: `gh pr edit <number> --add-reviewer <login>`. The user names the reviewer.
- **Read comments**: `gh pr view <number> --comments` for the discussion, `gh api repos/{owner}/{repo}/pulls/<number>/comments` for comments on particular lines.
- **Record sign-off**: an approving review on the current head commit (`gh pr view <number> --json reviews,headRefOid`). A commit pushed after the approval needs a new one. Copy the reviewer, the commit and the time into the run's `review/responses.jsonl`.

Pushing the branch, opening the pull request and requesting a reviewer are `needs-approval` actions.
