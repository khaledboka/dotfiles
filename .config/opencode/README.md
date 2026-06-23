# opencode Config

Global opencode configuration at `~/.config/opencode/opencode.json`.

## Permission Rationale

### `edit: allow` (secrets hard-denied)

File modifications are **trusted**, not gated — every opencode session runs inside
a git-tracked project with proper version control. Accidental or unwanted changes
can be reverted via `git diff`/`git checkout`.

Hard-blocked file types (never readable or writable):
- `*.env`, `*.env.*` — environment secrets
- `*.tfvars`, `*.tfstate` — Terraform state/sensitive vars

### `bash: ask`

Shell commands **always prompt** — the primary safeguard against unwanted system
changes. Even with git safety, destructive commands (`rm -rf`, `dd`, etc.) can
cause damage outside the repo.

### Other tools (all default `allow`)

- **`read`/`grep`/`glob`/`list`** — browsing is harmless
- **`task`** — subagents also inherit `bash: ask`, so spawning them isn't risky
- **`webfetch`/`websearch`** — trusted not to make unwanted external calls
- **`question`/`todowrite`/`skill`** — interactive/low-risk

## Tool Reference

| Permission key | Setting | Blocks |
|---|---|---|
| `read` | `allow` | `.env`, `.tfvars`, `.tfstate` |
| `edit` | `allow` | `.env`, `.tfvars`, `.tfstate` |
| `grep` | `allow` | `.env`, `.tfvars`, `.tfstate` |
| `glob` | `allow` | `.env`, `.tfvars`, `.tfstate` |
| `list` | `allow` | — |
| `bash` | `ask` | — |
| `task` | `allow` | — |
| `webfetch` | `allow` | — |
| `websearch` | `allow` | — |
| `question` | `allow` | — |
| `todowrite` | `allow` | — |
| `skill` | `allow` | — |
| `external_directory` | `allow` | — |
| `lsp` | `allow` | — |
