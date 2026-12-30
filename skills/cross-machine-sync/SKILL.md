---
name: cross-machine-sync
description: On-demand sync across multiple machines. When the user says "sync", "sync <object>", "sync <object> to <machine>", "only sync X", or asks to move skills, rules, tools, or artifacts between machines, run only the named scope and leave everything else untouched.
whenToUse: Use when the user invokes the sync keyword, requests a machine-to-machine transfer, asks to check whether skills or rules are present on another machine, or when a newly added skill must be distributed to multiple agent directories.
enabled: true
---

# Cross-machine sync

A portable procedure for keeping a shared skills library, agent rules, tools, and artifacts consistent across several machines without over-reaching.

## 1. Command grammar

**"sync [objects...] [to <machine>]" — do only what is named; leave the rest untouched.**

| User says | Scope |
|---|---|
| "sync" / "sync now" | Full SOP, all online machines |
| "sync <object>" | Only that object (skill / rule / tool / artifact / backup) |
| "sync <object> to <machine>" | Only that object, only that machine |
| "sync to <machine>" | Full SOP on that machine |
| "only sync X" / "just sync X" | Narrowest possible execution |
| object is ambiguous | ask one short clarifying question with options; do not guess |

**Targets:** no machine named means all online machines; "this machine" means the current one; `<machine>` means only that machine.

### Guardrails

1. **Object lock** — if an object is named, touch only it. If something else is missing, note it under "pending" in the receipt; do not fix it silently.
2. **Target lock** — do not broadcast to other machines.
3. **Read before write** — inspect the target first; back up before overwriting.
4. **No silent overwrite** — archive conflicts as `_archive/<name>-<date>` or `*.bak-YYYYMMDD-HHMM`.
5. **Three-line receipt** — report what was synced, the result, and what was untouched.
6. **Secrets stay out** — never copy tokens, keys, cookies, or login state into a shared library or repository.

## 2. Asset layers

- **L1 — Skills library:** a single source directory, e.g. `main-pc:<data-disk>\SharedSkills`, with one folder per skill and a `README.md` index.
- **L2 — Agent directories and rules:** links from each agent's skills directory to the library; global `AGENTS.md` pointers; per-machine role files.
- **L3 — Tools and workbenches:** CLI tools, plugins, and local services required by the skills.
- **L4 — Data and artifacts:** outputs, backups, and verification files.
- **L5 — Full sync:** L1 through L4. "sync" with no arguments means L5.

## 3. Eight-step SOP

1. **Inventory the target:** hostname, OS, disks, free space, installed tools, existing directories.
2. **Choose storage:** install reusable assets on the data disk; keep system disks disposable; do not change network settings.
3. **Install base tools:** language runtimes, package managers, domain tools; record versions and run a smoke test.
4. **Sync the skill library:** copy the source library to the target, then run `scripts/link-skill.ps1 -Status` to check links.
5. **Distribute to agents:** create junctions/symlinks in each agent's skills directory; update the library index.
6. **Sync rules and identity pointers:** copy generic templates and machine-specific paths; back up existing files first.
7. **Sync tools and workbenches:** install plugins and local services; run their health checks.
8. **Sync data and verify:** copy artifacts or restore from backup; compare hashes; write the receipt and log.

Detailed steps: [`references/sync-sop.md`](references/sync-sop.md). Command examples: [`references/sync-command-reference.md`](references/sync-command-reference.md).

## 4. Example machine map

Replace the names and paths with your own.

| Machine | Role | Paths |
|---|---|---|
| `main-pc` | Controller; source of truth | `<data-disk>\SharedSkills`; agent config directories |
| `node-a` | Compute worker | `<data-disk>\SharedSkills`; `<data-disk>\Tools` |
| `node-b` | Compute worker | `<data-disk>\SharedSkills`; `<data-disk>\Tools` |
| `vm` | Linux coordinator / archive | `~/.agents/skills`; `~/work/verify_run` |
| `tablet` | Portable backup | `/sdcard/Download/Backup` |

## 5. Command examples

```powershell
# Link one skill into every configured agent directory
powershell -ExecutionPolicy Bypass -File <data-disk>\SharedSkills\link-skill.ps1 -Name <skill-name>

# Report link status for every skill
powershell -ExecutionPolicy Bypass -File <data-disk>\SharedSkills\link-skill.ps1 -Status

# Inspect a junction on Windows
Get-ChildItem "$env:USERPROFILE\.claude\skills" | Select-Object Name, LinkType, Target
```

```bash
# Check that a skill exists on a Linux machine
test -f ~/.agents/skills/<skill-name>/SKILL.md && echo OK

# Compare a target copy with the source
diff -r /path/to/source/<skill-name> ~/.agents/skills/<skill-name>
```

## 6. Receipt template

```text
[Sync receipt] <YYYY-MM-DD HH:MM> source=<source> target=<target>
Synced: <object> -> <target> | result: <count/status> | hash match: <yes/no>
Untouched: everything else | Pending: <offline machine or missing item>
```

## 7. Pitfalls

1. **Ephemeral disks are not backups.** A worker machine may restore or wipe local disks after reboot. Keep the source and at least one verified off-machine copy elsewhere.
2. **Do not change network settings during sync.** A network misconfiguration can cut off remote access.
3. **App cloud sync is not the same as the local shared library.** Skills synced by an app's account may not include local library skills; link them explicitly.
4. **An unverified sync is not done.** Check links, read `SKILL.md`, compare hashes, and run health checks before reporting success.
5. **Write failures must be reported.** If a path is read-only, a file is locked, or a target is offline, say so instead of claiming success.
6. **Keep secrets out of shared storage.** Tokens, API keys, cookies, and login state belong in a local secret store, never in the shared library or a repository.

## 8. Optional improvements

- `sync-manifest.json` recording per-machine synced time, hashes, and pending items.
- A pre-sync diff and automatic archive of conflicts.
- `sync-all.ps1` for Windows and `sync-check.sh` for Linux.
- A read-only daily verification job.
