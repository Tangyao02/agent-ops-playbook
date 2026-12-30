# Workflow framework: from request to verified delivery

This document describes a reusable delivery loop for agent-assisted work. It is intentionally domain-neutral: the same structure applies to design, engineering, research, writing, and deployment.

## 1. The eight-step loop

### Step 1 — Lock the request

- Restate the source request in your own words before doing anything else.
- Confirm the **delivery format** first: file type, platform, resolution, language, deadline.
- Where a requirement is ambiguous, present concrete options instead of guessing.
- Record what is explicitly out of scope.

**Exit condition:** the requester can point at the restatement and say "yes, that is what I meant."

### Step 2 — Decompose the work

- Split the job into 5–8 stages.
- For each stage, list the capability, input, output, and verification method.
- Identify which stages can run in parallel and which have hard dependencies.
- Do not start production until the dependency graph is clear.

**Exit condition:** every stage has an owner, an output path, and an acceptance check.

### Step 3 — Research the field

- Check local skills and existing assets first.
- Search public repositories, package registries, and comparable projects.
- Compare at least two viable approaches on cost, quality, maintenance, and license.
- Prefer proven building blocks over custom code unless the custom part is the differentiator.

**Exit condition:** the chosen approach has a stated reason and a fallback.

### Step 4 — Parallelize with explicit boundaries

- Keep one coordinator responsible for integration and final judgment.
- Give each sub-task a bounded brief: file ownership, required output, acceptance criteria, and where to write it.
- Sub-agents report evidence, not just opinions: paths, counts, dimensions, checksums, test results.
- The coordinator integrates and verifies; it does not merely concatenate reports.

**Exit condition:** every sub-task output exists at the agreed path and passes its local check.

### Step 5 — Check environment and permissions

- Confirm which machine executes each stage and what is installed there.
- Install missing dependencies directly when authorized; record versions.
- Keep large dependencies, caches, and intermediate media on a data disk.
- Do not change network settings unless the task explicitly requires it.
- Respect confirmation boundaries for destructive, financial, or external actions.

**Exit condition:** the environment is reproducible from a written list.

### Step 6 — Report by stages

- After each stage, report: conclusion first, then evidence and numbers.
- Include the output path and a checksum when the stage produces a file.
- Save a copy off the working machine after each stage; an ephemeral machine is not a backup.
- State what is done, what is not done, and what is at risk.

**Exit condition:** a reader can verify the stage without opening the working session.

### Step 7 — Review and rework

- Use an independent reviewer whenever the deliverable has measurable quality criteria.
- Reject below-bar work; do not negotiate the bar after seeing the result.
- Never overwrite an accepted version silently: increment the version or archive the old one.
- Return concrete fixes, ranked by impact, with locations or frame numbers where applicable.

**Exit condition:** the reviewer passes the artifact against the published rubric, or the limitation is stated honestly.

### Step 8 — Close out

- Package the deliverables with a manifest and checksums.
- Keep one complete off-machine copy and verify the checksums match.
- Write lessons back into memory, skills, or checklists.
- Record unresolved issues and known risks.

**Exit condition:** the package can be handed to someone else without this chat history.

## 2. Independent reviewer pattern

The reviewer is a separate role from the producer. Its job is to find what is wrong before the customer does.

### Rules

1. **Read-only.** The reviewer does not edit production files and does not produce the artifact.
2. **Direct inspection.** Do not trust the producer's self-report; open the actual artifact.
3. **Recompute hard metrics.** Write or run a script for dimensions, counts, overlaps, coverage, checksums, or other objective measures.
4. **Score with a published rubric.** Example weighting: visual quality 40%, structure 30%, craft 30%. A typical pass requires a total of at least 90 with no critical defect.
5. **Fail with a fix list.** A failed review returns the top 5 required changes, with locations.
6. **Record each round.** Write `audit_roundN.md` with findings and evidence.

### Review types

| Artifact type | Reviewer behavior |
|---|---|
| Visual / 3D / physical | Inspect each required view or part; verify dimensions, seams, watertightness, part count |
| Video / animation | Check frame by frame; report defects with frame numbers |
| Document / research | Verify claims against sources; check structure, citations, and consistency |
| Code / deployment | Run tests and a clean-start reproduction; check secrets and permissions |
| Data / spreadsheet | Recompute totals and spot-check formulas; verify row counts and edge cases |

## 3. Verification gates

Adapt the gate names to your domain. A generic sequence:

- **G0 — Inputs complete:** source files, references, and constraints are present.
- **G1 — Plan accepted:** scope, stages, and acceptance criteria are written down.
- **G2 — Prototype works:** the smallest end-to-end path runs.
- **G3 — Production complete:** all required parts exist and pass local checks.
- **G4 — Independent review:** reviewer passes the artifact or returns a fix list.
- **G5 — Package ready:** manifest, checksums, and off-machine copy verified.
- **G6 — Handoff:** delivery link and limitations communicated.

Do not skip a gate because a later stage "will catch it."

## 4. Failure modes to design against

- **Silent overwrite:** replace with versioned filenames and backups.
- **Ephemeral machine as storage:** treat it as compute only; sync outputs to durable storage.
- **Self-grading:** separate producer and reviewer.
- **Unverified "done":** require a status check, hash match, or test result.
- **Scope creep during sync or cleanup:** lock the object list; put extras in a "todo" line instead of doing them.
- **Secrets in shared assets:** never put tokens, keys, cookies, or login state in a shared library or repository.
- **Unbounded agent chatter:** require structured handoffs: conclusion, evidence, paths, pending items.
