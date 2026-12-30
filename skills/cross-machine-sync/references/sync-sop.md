# Cross-machine sync SOP (detailed)

This is the long-form procedure behind `SKILL.md`. It assumes a source machine, one or more target machines, and a shared skills library.

## 0. Before you start

Confirm:

- the requested scope (full sync, one object, or one object to one machine);
- the source and target machines;
- whether the target is online and reachable;
- whether any target file will be overwritten (if yes, back it up first);
- where the sync log will be written.

If the scope is unclear, ask one short question with concrete options.

## 1. Inventory the target

```powershell
hostname
Get-PSDrive -PSProvider FileSystem | Select-Object Name, Used, Free
```

```bash
hostname
df -h
```

Record:

- OS and shell;
- available disks and free space;
- whether local disks survive reboot;
- existing shared library paths;
- already-installed tools.

## 2. Choose storage locations

- Keep reusable source on the controller machine.
- Keep large tools, caches, and media on a data disk.
- Treat system disks and ephemeral worker disks as replaceable.
- Do not modify network configuration as part of sync.

## 3. Install base tools

Install only what the target's role requires. Verify each tool:

```powershell
python --version
node --version
git --version
```

Record versions in the sync log.

## 4. Sync the shared skill library

Source example: `<data-disk>\SharedSkills`. Target example: `<data-disk>\SharedSkills`.

```powershell
# Archive an existing target copy before replacing it
if (Test-Path <data-disk>\SharedSkills) {
  Compress-Archive <data-disk>\SharedSkills\* "<data-disk>\_archive\SharedSkills-$(Get-Date -Format yyyyMMdd-HHmm).zip" -Force
}

# Copy the library (omit .git and private files)
robocopy <data-disk>\SharedSkills <data-disk>\SharedSkills /E /XD .git _archive node_modules .venv /XF *.bak* .env
```

Verify the copy:

```powershell
Get-ChildItem <data-disk>\SharedSkills -Directory |
  Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') } |
  Measure-Object
```

Run the link helper:

```powershell
powershell -ExecutionPolicy Bypass -File <data-disk>\SharedSkills\link-skill.ps1 -Lib <data-disk>\SharedSkills -Status
powershell -ExecutionPolicy Bypass -File <data-disk>\SharedSkills\link-skill.ps1 -Lib <data-disk>\SharedSkills
```

## 5. Distribute to agent directories

By default `link-skill.ps1` links into the user profile's `.agents`, `.claude`, `.codex`, `.gemini`, and `.cursor` skills folders. Override with `-AgentDirs` if your agents use different locations.

```powershell
powershell -ExecutionPolicy Bypass -File <data-disk>\SharedSkills\link-skill.ps1 `
  -Lib <data-disk>\SharedSkills `
  -AgentDirs "C:\Users\<user>\.claude\skills","C:\Users\<user>\.codex\skills"
```

Check each expected `SKILL.md` is readable through the link.

## 6. Sync rules and pointers

Keep one generic template in `templates/AGENTS.md.example`. On each machine, create the local file from the template and fill in only that machine's paths.

Before modifying an existing file:

```powershell
Copy-Item "$env:USERPROFILE\AGENTS.md" "$env:USERPROFILE\AGENTS.md.bak-$(Get-Date -Format yyyyMMdd-HHmm)"
```

Verify after writing:

```powershell
Get-Content "$env:USERPROFILE\AGENTS.md" -TotalCount 20
```

## 7. Sync tools and workbenches

For each tool or local service:

1. install or copy it to the agreed data-disk path;
2. verify its version or health endpoint;
3. record any machine-specific configuration;
4. do not copy secrets in plain text.

## 8. Sync data and verify

When copying artifacts:

```powershell
Get-FileHash <file> -Algorithm MD5
```

Compare source and target hashes. On Linux:

```bash
md5sum <file>
```

Write the receipt and append it to your sync log.

## 9. Emergency restore after a worker disk reset

If a worker machine loses its local library:

1. On the source machine, archive the library:
   ```powershell
   Compress-Archive <data-disk>\SharedSkills\* "<data-disk>\_tmp\SharedSkills-$(Get-Date -Format yyyyMMdd-HHmm).zip"
   ```
2. Upload the archive to your own cloud storage or transfer it over your private network.
3. On the worker, download and extract to the data disk:
   ```powershell
   Expand-Archive <data-disk>\_tmp\SharedSkills.zip -DestinationPath <data-disk>\SharedSkills -Force
   ```
4. Re-run `link-skill.ps1` with the worker's paths.
5. Verify links and `SKILL.md` files.
6. Delete the temporary archive and record the receipt.

## 10. Verification checklist

- [ ] Source and target paths recorded.
- [ ] Backups created before any overwrite.
- [ ] Skill count matches the source.
- [ ] All expected agent links report `LINKED`.
- [ ] Each linked `SKILL.md` is readable.
- [ ] Hash comparison matches for copied artifacts.
- [ ] Tool versions or health checks pass.
- [ ] Receipt written with three lines.
- [ ] No secrets or private files copied.
