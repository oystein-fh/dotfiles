# AGENTS.md — Working Agreement for This Dotfiles Repo

This repository contains personal dotfiles (Vim, IDE/Vim emulation, editor settings, shell config, etc.).
Changes should be **safe**, **reversible**, and **portable** across machines.

## Goals
- Keep configuration **minimal, stable, and fast**.
- Prefer **cross-platform compatibility** (Linux first; avoid OS-specific hacks unless necessary).
- Avoid breaking changes without a clear migration path.

## Non-goals
- No big refactors “for style”.
- No introducing heavy plugin frameworks or large dependency chains unless explicitly requested.
- No machine-specific secrets or credentials.

## Repository conventions
- Treat this repo as **source-of-truth**; generated files should not be committed.
- Prefer **small, isolated commits** per tool (Vim vs IDE vs shell), unless a coordinated change is required.
- Keep comments concise and focused on “why”, not “what”.

## Editing rules (very important)
1. **Do not remove** existing settings unless:
   - They are clearly obsolete, or
   - You add a replacement that preserves behavior.
2. Prefer **additive** changes (new section / guarded logic) over modifying many existing lines.
3. Any potentially disruptive change must include:
   - Rationale
   - Rollback instructions
4. Keep defaults conservative. Performance and predictability > cleverness.

## Portability & safety
- No absolute paths to a specific username or home directory unless guarded.
- Prefer `$HOME` and environment variables.
- Do not assume a plugin/program is installed; guard optional integrations.
- Avoid shell commands with side effects in startup files (e.g., auto-install, network calls).

## Vim / .vimrc guidelines
- Prefer built-in functionality over plugins.
- If adding mappings:
  - Avoid overriding common defaults unless there is a clear benefit.
  - Keep mappings grouped and documented.
- Use feature checks when needed, e.g.:
  - `if has('nvim') ... endif`
  - `if exists(':SomeCommand') ... endif`

## IDE Vim / .ideavimrc guidelines
- Do not assume IDE actions exist across all JetBrains products.
- Prefer stable action names and document the IDE version quirks if relevant.
- Keep leader mappings organized and avoid conflicts with terminal/Vim.

## Editor settings (e.g., settings.json)
- Avoid workspace-only assumptions (paths, project names).
- Don’t enable experimental settings unless explicitly desired.
- If adding formatters/linters, prefer ones already used elsewhere in the repo.

## What you should ask before making big changes
Agents should ask (or at least state assumptions) before:
- Switching plugin managers / adding a plugin framework
- Changing leader key conventions
- Rewriting file structure across tools
- Enforcing new formatting standards repo-wide

## Security & privacy
- Never commit secrets: tokens, SSH keys, private URLs, internal hostnames.
- If configuration requires sensitive values, use environment variables and document them.

## Documentation updates
If you add/modify a feature (mapping, formatter, plugin), also update:
- A short note near the config change, and/or
- README section (if present) listing key behavior.

## Output format for changes
When proposing changes, provide:
- A brief summary of intent
- A diff (or patch-style snippet)
- Any migration/rollback note (if behavior changes)

## Git workflow (required)

Agents must produce changes as a clean Git commit (or a small series of commits) unless the user explicitly asks for “no commits”.

### Branching
- Work on a dedicated branch:
  - `chore/<topic>` for maintenance
  - `feat/<topic>` for new behavior
  - `fix/<topic>` for bugfixes

### Commit requirements
- Do not leave working tree dirty at the end.
- Each commit must:
  - Be scoped to one concern (Vim vs IDE vs shell, etc.)
  - Include a clear message explaining **why** the change exists
  - Avoid bundling unrelated formatting churn

### Commit message format
Use Conventional Commits:

- `feat(vim): ...`
- `fix(ideavim): ...`
- `chore(vscode): ...`
- `docs: ...`

Include a short test note in the body when relevant, e.g.
- `Test: opened Vim, no startup errors`

### Pre-commit checks (lightweight)
Before committing:
- Ensure no secrets were added.
- Ensure no obvious machine-specific absolute paths were introduced.
- Run at minimum:
  - `git diff`
  - `git status`

### Deliverable
When finished, provide:
- The commit hash(es)
- A short summary of what changed
- Any rollback note if behavior changed

