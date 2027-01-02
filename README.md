# agent-ops-playbook

> Multi-machine, multi-agent operations: a practical playbook for turning infrastructure, methodology, and production workflows into a repeatable pipeline.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Docs: CC-BY-4.0](https://img.shields.io/badge/Docs-CC--BY--4.0-lightgrey.svg)](LICENSE-docs)
[![Skill: cross-machine-sync](https://img.shields.io/badge/Skill-cross--machine--sync-blue.svg)](skills/cross-machine-sync/SKILL.md)

**English (short):** A portable playbook for running AI agents across several machines. It packages an eight-step delivery workflow, an independent reviewer ("overseer agent") QA pattern, and a `cross-machine-sync` skill that moves only the requested objects between machines.

## What this is

This is not another prompt collection. It is an operating model for running AI assistants as a small, accountable team:

- **Four layers:** infrastructure, methodology, production workflows, and deliverables.
- **A delivery loop:** lock scope, decompose the task, research, parallelize, check permissions, report progress, review and rework, then package and record lessons.
- **Independent QA:** a reviewer role that only inspects, scores, and rejects; the producer does not grade its own work.
- **On-demand sync:** a single command vocabulary that moves skills, rules, tools, or artifacts without silently touching anything else.

The working principle is simple: **start from facts, verify with numbers, and judge by evidence.**

## Repository layout

```text
agent-ops-playbook/
├── docs/
│   ├── 01-workflow-framework.md      # Eight-step workflow and independent QA
│   ├── 02-system-blueprint.md        # Four-layer operating model
│   └── 03-open-source-checklist.md   # Safe public-release checklist
├── skills/
│   ├── cross-machine-sync/           # Installable agent skill
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── sync-sop.md
│   │       └── sync-command-reference.md
│   └── xianbao-agent/                # Daily deal-scout rule set (Chinese)
│       ├── SKILL.md
│       ├── README.md
│       └── references/
│           ├── account-profile.template.md
│           └── grill-me-alignment.md
├── templates/
│   ├── AGENTS.md.example             # Minimal agent roles and guardrails
│   └── global-pointer.AGENTS.md.example
├── scripts/
│   └── link-skill.ps1                # Link a skills library into multiple agents (Windows)
├── LICENSE                           # MIT (code, scripts, templates)
├── LICENSE-docs                      # CC-BY-4.0 (documentation)
├── CONTRIBUTING.md
├── SECURITY.md
├── CODE_OF_CONDUCT.md
└── CHANGELOG.md
```

## Core ideas

### 1. Four-layer operating model

```text
L4  Deliverables     Artifacts + checksums + delivery package
L3  Production       Reusable workflows: design, build, review, deploy, teach
L2  Methodology      Eight-step workflow + independent QA gates + numeric thresholds
L1  Infrastructure   Machines, shared skill library, memory/experience, rules, tools, backups
```

Production invokes L1 and L2; retrospectives write lessons back into L1 and L2.

### 2. Eight-step delivery loop

1. **Lock the request** — restate the source request, surface options where it is ambiguous, and confirm the delivery format first.
2. **Decompose the work** — list 5–8 stages and the capabilities each stage needs before starting.
3. **Research the field** — check local skills, public repositories, package registries, and comparable solutions; compare before choosing.
4. **Parallelize** — keep one coordinator plus bounded sub-tasks with explicit file ownership, acceptance criteria, and output locations.
5. **Check environment and permissions** — confirm which machine runs what, install missing dependencies, and keep large files off small system disks.
6. **Report by stages** — include evidence, numbers, and the conclusion; save off-machine after each stage.
7. **Review and rework** — reject anything below the agreed bar; never overwrite an accepted version silently; increment versions.
8. **Close out** — deliver a package, manifest, checksums, and a short retrospective; write reusable lessons back to memory or skills.

See [`docs/01-workflow-framework.md`](docs/01-workflow-framework.md).

### 3. Independent reviewer ("overseer agent")

The reviewer acts as the customer's stand-in:

- **Read-only** — does not edit production files or generate the deliverable.
- **Inspects directly** — opens the actual output, checks each required part, and recomputes hard metrics with its own script.
- **Scores explicitly** — uses a published rubric and a pass threshold; anything below the bar fails with a ranked list of required fixes.
- **Keeps the trail** — records findings in `audit_roundN.md` until the gate passes.

The exact rubric and thresholds depend on the domain; the pattern is what transfers.

### 4. On-demand sync

**"sync [objects...] [to <machine>]" — move only what is named; leave everything else untouched.**

| Request | Scope |
|---|---|
| "sync" | Full SOP, all online machines |
| "sync <object>" | Only that object (skill / rule / tool / artifact) |
| "sync <object> to <machine>" | Only that object, only that machine |
| "only sync X" | Narrowest possible execution |

Guardrails: lock the object, lock the target, read before write, back up before overwriting, and return a fixed three-line receipt. See [`skills/cross-machine-sync/SKILL.md`](skills/cross-machine-sync/SKILL.md).

### 5. Daily deal-scout (`xianbao-agent`)

A scheduled rule set that collects public welfare/deal announcements with Python, verifies them against official sources, pushes a short daily briefing three times a day, auto-takes part in eligible offers, and uses a `/grill-me` Q&A script to align the deployer's account profile before the first run. See [`skills/xianbao-agent/README.md`](skills/xianbao-agent/README.md).

## Quick start

```powershell
# 1. Clone
git clone https://github.com/<your-account>/agent-ops-playbook.git
cd agent-ops-playbook

# 2. Install the sync skill into one of your agent skill directories
Copy-Item -Recurse skills\cross-machine-sync "$env:USERPROFILE\.claude\skills\cross-machine-sync"
# or ~/.agents/skills/, ~/.codex/skills/, ~/.gemini/skills/

# 3. On Windows, link a shared skill library into several agent directories
powershell -ExecutionPolicy Bypass -File scripts\link-skill.ps1 -Lib "<your-skill-library>" -Status
powershell -ExecutionPolicy Bypass -File scripts\link-skill.ps1 -Lib "<your-skill-library>" -Name cross-machine-sync

# 4. Copy templates\AGENTS.md.example to your machine's AGENTS.md and adapt it
```

> All machine names, paths, IP addresses, and examples in this repository are placeholders. Replace them with your own values and run a secret/PII scan before publishing your fork.

## Release process

See [`docs/03-open-source-checklist.md`](docs/03-open-source-checklist.md) for the pre-release checklist: license selection, documentation, secret/PII scanning, fresh git history, and visibility checks.

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Report security issues privately per [SECURITY.md](SECURITY.md). Participation is governed by [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## License

- Code, scripts, and templates: [MIT](LICENSE) © 2026 agent-ops-playbook contributors
- Documentation (`docs/`, `skills/**/*.md`): [CC-BY-4.0](LICENSE-docs)
