# Open-source release checklist

Use this checklist before making an internal repository public. The goal is a repository that is safe to publish, easy to reuse, and free of personal or customer data.

## 1. Release principles

1. **Choose a recognized license.** Use an OSI-approved license for code and a clear license for documentation. This repository uses MIT for code/scripts/templates and CC-BY-4.0 for documentation.
2. **State the license in the README.** Link the license files and name the covered paths.
3. **Write a README that answers:** what is it, why does it exist, how is it structured, how do I run it, and how is it licensed?
4. **Add community files:** `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, and `CHANGELOG.md`.
5. **Use GitHub-recognized filenames** so the platform surfaces them automatically.
6. **Scan the entire history, not just the latest commit.** Secrets or personal data in an old commit are still reachable.
7. **Publish from a fresh history when the old history contains anything private.** Rewriting a public repository is not a reliable recall; create a clean repository.
8. **Remove personal, customer, and internal data.** Replace names, paths, hostnames, IPs, account IDs, and project details with placeholders.
9. **Do not publish third-party code without its license and attribution.** Keep third-party skills or assets out of the repository unless their license allows redistribution.
10. **Verify visibility after publishing.** Open the public URL in a logged-out session and confirm the expected content is visible.

## 2. Data to remove or replace

Search the working tree and the full git history for:

- real names, usernames, email addresses, phone numbers, ID numbers;
- personal or company account IDs;
- API keys, tokens, passwords, cookies, SSH keys, certificates;
- private IP addresses, Tailscale/overlay IPs, device serial numbers;
- hostnames and machine-specific paths;
- customer names, project code names, contract details;
- chat quotes, internal incident write-ups, and personal preferences;
- screenshots that contain any of the above.

Use placeholders such as `main-pc`, `node-a`, `node-b`, `vm`, `tablet`, `customer-a`, `<user>`, `<token>`, `<tailscale-ip>`.

### Suggested scan patterns

```text
-----BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY-----
ghp_[A-Za-z0-9]{20,}
github_pat_[A-Za-z0-9_]{20,}
sk-[A-Za-z0-9]{20,}
AKIA[0-9A-Z]{16}
[0-9]{17}[0-9Xx]
1[3-9][0-9]{9}
[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}
```

Also search manually for personal names, project names, internal tool names, and private paths. Run the scan on:

```bash
git grep -n -I -E '<pattern>' $(git rev-list --all)
```

## 3. Publishing sequence

1. Freeze and back up the private repository.
2. Audit the working tree and all commits.
3. Create a clean directory with rewritten, generic content.
4. Initialize a new git repository with a single initial commit (or a deliberately curated history).
5. Run the secret/PII scan on the clean directory and its history.
6. Create the public repository and push the clean history.
7. Verify the public page, file list, commit history, and raw file URLs while logged out.
8. Keep the original repository private if it contains personal or customer data.
9. Tag the release and update `CHANGELOG.md`.

## 4. Useful references

- Open Source Guides — Starting an Open Source Project: <https://opensource.guide/starting-a-project/>
- Linux Foundation — Recommended Practices for Hosting and Managing Open Source Projects on GitHub
- Microsoft Learn — Common open-source licenses: <https://learn.microsoft.com/training/modules/implement-open-source-software-azure/6-explore-common-licenses>
- BC Developer Guide — License choices: <https://dev.developer.gov.bc.ca/>
- Trail of Bits — Open-sourcing a repository: <https://trailofbits.com/skills/open-sourcing/>

## 5. Post-release checks

- [ ] Public page loads in a logged-out browser.
- [ ] Default branch shows only the clean files.
- [ ] Commit history contains only the intended commits.
- [ ] No secrets or personal identifiers in the tree or history.
- [ ] License files and README links resolve.
- [ ] No private repository, screenshot, or attachment URL remains in the docs.
- [ ] Topics and description are appropriate for a public audience.
- [ ] Issues/security reporting path is documented.
