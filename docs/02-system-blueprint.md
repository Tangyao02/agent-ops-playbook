# System blueprint: four-layer agent operations

The operating model has four layers. Production work calls L1 and L2; retrospectives write improvements back into them.

```text
L4  Deliverables      Artifacts + manifest + checksums + handoff
L3  Production        Reusable workflows and quality gates
L2  Methodology       Delivery loop, reviewer role, rubrics
L1  Infrastructure    Machines, skills, rules, memory, tools, backups
```

## L1 — Infrastructure

L1 is the part that makes the rest repeatable. A minimal setup has:

- **A machine map:** which machine is the source of truth, which are workers, which are ephemeral.
- **A shared skills library:** one directory that holds reusable skill folders, each with a `SKILL.md`.
- **Agent links:** each agent's skills directory links to the shared library instead of keeping a copy.
- **Rules:** a global `AGENTS.md` (or equivalent) that states roles, paths, safety boundaries, and reporting format.
- **Memory and experience:** a place for durable preferences, recurring lessons, and post-task write-ups.
- **Tools:** base runtimes and domain tools, with versions recorded.
- **Backups:** at least one copy off every ephemeral machine, verified by checksum.
- **A sync skill:** a written procedure for moving objects between machines without side effects.

### Example machine map

Replace every placeholder with your own values.

| Machine | Role | Typical paths |
|---|---|---|
| `main-pc` | Controller and source of truth | `<data-disk>\SharedSkills`; agent config directories |
| `node-a` | Compute worker | `<data-disk>\SharedSkills`; `<data-disk>\Tools` |
| `node-b` | Compute worker | `<data-disk>\SharedSkills`; `<data-disk>\Tools` |
| `vm` | Linux coordinator / archive | `~/.agents/skills`; `~/work/verify_run` |
| `tablet` | Portable backup | `/sdcard/Download/Backup` |

Rules for ephemeral machines:

- Assume local disks may be reset.
- Put reusable source on `main-pc` and a second copy on a cloud drive or controller.
- Never make an ephemeral machine the only holder of a deliverable.

## L2 — Methodology

L2 contains the decision rules and quality bars:

- the eight-step delivery loop in [`01-workflow-framework.md`](01-workflow-framework.md);
- the independent reviewer role;
- domain rubrics and numeric thresholds;
- escalation boundaries for destructive, financial, or external actions;
- a fixed reporting format.

A useful report is short and checkable:

```text
Conclusion: <one sentence>
Evidence: <paths, counts, metrics, checksums>
Pending: <what is not done and why>
Risk: <what could fail next>
```

## L3 — Production

L3 turns L2 into repeatable workflows. Each workflow should specify:

1. required inputs;
2. the stages and their order;
3. tools and versions;
4. the accepted output format;
5. objective checks;
6. packaging and handoff steps.

Keep workflows modular. A design workflow should not depend on a specific chat session, and a deployment workflow should not depend on one machine's temporary state.

## L4 — Deliverables

Every delivery should contain:

- the final artifact(s) in the requested format;
- a manifest listing paths, sizes, and checksums;
- the verification result;
- known limitations and any unfinished items;
- where the backup copy lives.

Deliver one artifact through one channel. Duplicate links and stale versions cause confusion; archive old versions instead of leaving them alongside the final one.

## Sync design principles

The `cross-machine-sync` skill in this repository implements L1 maintenance. Its design rules are:

1. **Single source of truth.** Edit the shared library, then link or distribute; do not maintain divergent copies.
2. **On-demand scope.** "sync" alone means the full standard procedure; naming an object limits the work to that object.
3. **Read before write.** Inspect the target first; back up before overwriting.
4. **One-way flow.** Source to target; the target is not edited during sync.
5. **Evidence-based completion.** Run status checks, compare hashes, and test the target path before reporting success.
6. **Secrets stay out.** Tokens, keys, cookies, and login state are never copied into a shared library or repository.

See [`skills/cross-machine-sync/SKILL.md`](../skills/cross-machine-sync/SKILL.md) and its references.
