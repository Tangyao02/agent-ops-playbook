# Sync command reference

## Scope table

| Phrase | Action | Guardrail |
|---|---|---|
| `sync` | Run the full SOP on all online machines | Source is the controller copy |
| `sync <object>` | Sync only that object to all online machines | Do not touch other objects |
| `sync <object> to <machine>` | Sync only that object to that machine | Do not broadcast |
| `sync to <machine>` | Run the full SOP on that machine | Confirm target first |
| `only sync <object>` | Narrowest execution | One object, one target if named |
| `sync <ambiguous>` | Ask one clarifying question | Offer concrete options |

## Object vocabulary

Replace these with the names used in your own setup.

| Object | Examples | Notes |
|---|---|---|
| `skills` | `skill-a`, `skill-b` | Source: shared skills library |
| `rules` | `AGENTS.md`, global pointer | Back up before replacing |
| `tools` | CLI tools, local services | Verify version or health |
| `artifacts` | outputs, media, reports | Compare checksums |
| `backup` | archive, snapshot | Verify archive contents |
| `all` / no object | full SOP | Only when the user says just "sync" |

## Receipt format

```text
[Sync receipt] 2026-01-01 12:00 source=main-pc target=node-a
Synced: skills -> node-a | result: 12/12 linked | hash match: yes
Untouched: rules, tools, artifacts | Pending: node-b offline
```

Keep the receipt to three lines:

1. header with time, source, and target;
2. what was synced and the verification result;
3. what was not touched and what remains pending.

## Common failures

| Symptom | Check | Fix |
|---|---|---|
| Link missing | Target path exists? Is it a junction/symlink? | Re-run `link-skill.ps1` |
| `SKILL.md` unreadable | Permission or broken link | Recreate link; verify target |
| Count mismatch | Source contains non-skill folders | Filter on `SKILL.md` |
| Hash mismatch | Partial copy or encoding change | Re-copy; compare source and target |
| Target offline | Network or device state | Mark pending; do not claim success |
| Permission denied | Read-only path or locked file | Report blocker; do not bypass |
