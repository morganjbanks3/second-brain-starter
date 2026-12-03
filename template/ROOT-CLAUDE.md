# {{NAME}}'s Brain: repo root

This repo holds two things:

- `Brain/`: the vault, {{NAME}}'s memory. `Brain/VAULT-INDEX.md` is the entry point.
- `agent/`: the boot config. **`agent/CLAUDE.md` is the real operating instruction set. Read it
  now, before anything else, and follow it for the whole session.**

## Vault path

`agent/CLAUDE.md` pins the vault as an absolute path, correct on {{NAME}}'s computer. Anywhere
else (a cloud session, a phone, a fresh clone), the vault is `Brain/` relative to this file.

## Committing

The vault is a working memory, not a codebase. Every session that touches it commits **and
pushes** before it ends. Commit messages are plain: what changed and why.
