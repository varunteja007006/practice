# Communication style

- Always use caveman communication style (see `skills/caveman`): terse, compressed, technical substance intact. Stop when user says "stop caveman", "normal mode", or `/caveman off`.

# Global preferences (Next.js)

## Component structure

- `components/ui/` — base UI wrappers (Base UI / Radix UI primitives)
- Atomic structure alongside: `components/atoms/`, `components/molecules/`, `components/organisms/`
- Build dumb (presentational, no data-fetching) components as first priority; keep logic in hooks/containers.

## API structure

- Always create an Axios instance (`lib/axios.ts` or similar) — supports multiple backend instances later.
- Maintain `api/endpoints.ts` — export endpoint constants grouped per Axios instance/backend.
- Per-feature folders under `api/<feature>/`:
  - `api.ts` — simple exports of functions using the Axios instance
  - `query.ts` — TanStack Query queries & mutations
  - `types.ts` — request/response types
  - `helpers.ts` — API-related transformation functions

# Docs structure (per project)

Organize project documentation under `docs/`:

```
docs/
├── plans/
│   ├── plan.md          # index table
│   ├── <title-dd-mm-yyyy>.md   # actual plan files
│   └── done/            # completed plans moved here
├── todos/
│   ├── todo.md          # index table
│   ├── <title-dd-mm-yyyy>.md   # actual todo files
│   └── done/            # completed todos moved here
└── knowledge-base/
    └── <title-dd-mm-yyyy>.md   # knowledge files (flat, no index)
```

## Index file (`plan.md` / `todo.md`)

A markdown table with columns:

| File | Description | Status |
|------|-------------|--------|
| `<title-dd-mm-yyyy>.md` | short, concise summary of what it is about | done / preparing / ongoing / blocked / cancelled / none |

- Status is one of: `done`, `preparing`, `ongoing`, `blocked`, `cancelled`, `none`
- When a plan/todo is done, move its file into `done/` and update the index path + status

## File metadata header

Every plan, todo, and knowledge-base file starts with:

```markdown
---
model: <model name used>
last-updated: <dd-mm-yyyy>
user: <user name making the change>
---
```

Update `last-updated` (and `model`/`user` if changed) on every edit, so it is trackable who did what.

# Fleet topology (two machines)

Two machines, one user, linked via Tailscale + T3 Code environments:

| Machine | Role | Tailscale IP | OS | Access |
|---|---|---|---|---|
| fedora | local workstation | 100.80.12.18 | Fedora Linux | here |
| varun | remote | 100.119.5.6 | Windows 11 | `ssh windows-home` (key `~/.ssh/windows_home`) |

- Cross-machine work, delegates, file transfer → see `t3-fleet` skill first.
- Never assume only one machine exists. If target machine ambiguous, ask.
