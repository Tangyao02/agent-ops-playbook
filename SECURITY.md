# Security Policy

## Scope

This repository contains documentation, an agent skill (`skills/cross-machine-sync`), and a small PowerShell helper (`scripts/link-skill.ps1`). It has no server, network service, or embedded credential.

## What we deliberately do not ship

- No real hostnames, IP addresses, account names, email addresses, phone numbers, or ID numbers.
- No API keys, tokens, cookies, SSH keys, or login state.
- No customer names or proprietary deliverables.
- Machine names are generic placeholders such as `main-pc`, `node-a`, `node-b`, `vm`, and `tablet`.

If you fork and adapt these materials, keep it that way: run a secret scanner before pushing and replace personal paths with placeholders.

## Reporting a vulnerability

Do not open a public issue for security problems. Use GitHub's private vulnerability reporting (Security tab → Report a vulnerability) or contact the maintainer through GitHub.

Never paste real device serial numbers, IP addresses, tokens, cookies, or personal data into issues, pull requests, or screenshots. Redact first.

## Using the sync skill safely

The `cross-machine-sync` skill is an operating procedure for people or agents with full access to their own machines. When adapting it:

- Credentials, tokens, and login state never go into a shared skill library or a repository.
- Before overwriting a file on a target machine, make a backup (`*.bak-YYYYMMDD-HHMM`).
- Sync is one-way (source → target); the target machine is read-only during sync.
- Verify after every sync (status check, file hash, version check). Do not claim success without evidence.

This project is provided under the MIT License, without warranty. See `LICENSE`.
