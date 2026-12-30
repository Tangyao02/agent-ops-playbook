# Contributing

Issues and pull requests are welcome, in English or Chinese.

## Before opening an issue

- Include your OS, the agent runtime you use (Claude Code / Codex / Gemini CLI / other), and what you tried.
- For `cross-machine-sync`, include the sync receipt and the step that failed.
- **Redact first:** hostnames, IP addresses, usernames, tokens, and paths containing real names.

## Pull requests

- One topic per PR; explain the problem and how you verified the fix.
- Docs live in `docs/` and `skills/cross-machine-sync/references/`. If you change behaviour described in `SKILL.md`, update the corresponding reference and `CHANGELOG.md`.
- Keep examples de-identified: use `main-pc`, `node-a`, `node-b`, `vm`, `<user>`, and `customer-a` placeholders. Never include real names, IPs, account IDs, or client data.
- Keep `scripts/link-skill.ps1` dependency-free and compatible with Windows PowerShell 5.1 and PowerShell 7. Run `-Status` once to confirm it parses.
- Do not commit secrets, `*.bak*`, `.venv/`, `node_modules/`, or local configuration.

## Commit messages

Use a short imperative subject, for example `docs: add gate example` or `skill: clarify "only sync X" scope`.

## Licensing of contributions

By contributing, you agree that:

- code, scripts, and templates are licensed under the MIT License (see `LICENSE`);
- documentation is licensed under CC BY 4.0 (see `LICENSE-docs`).

## Code of Conduct

By participating, you agree to follow `CODE_OF_CONDUCT.md`.

## Security

Report security problems privately; see `SECURITY.md`.
