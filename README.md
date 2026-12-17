# Homelab-Stack

A secure-by-default starting point for a self-hosted homelab stack based on
Docker Compose. This repository contains documentation, governance files and
hardened examples — **no real credentials, hostnames or private configuration**.

## Principles

- **No secrets in Git.** Real values live in a local `.env` file (ignored by
  Git) or a secrets manager. Only `.env.example` with placeholders is tracked.
- **Localhost first.** Example services bind to `127.0.0.1` only. Expose a
  service to your LAN or the internet deliberately, ideally behind a reverse
  proxy with TLS and authentication.
- **Least privilege.** Containers run with dropped capabilities,
  `no-new-privileges`, read-only root filesystems where possible and without
  `privileged: true`.
- **Pinned images.** Pin image tags (ideally digests) and update them
  deliberately.
- **Backups before updates.** Back up persistent data before changing images
  or configuration, and test restores.

## Repository layout

```text
.
├── .env.example          # Placeholder configuration (copy to .env)
├── compose.example.yaml  # Hardened example service (copy to compose.yaml)
├── scripts/validate.sh   # Checks Compose files for security mistakes
├── SECURITY.md           # How to report vulnerabilities
├── CONTRIBUTING.md       # How to contribute
└── CODE_OF_CONDUCT.md
```

## Getting started

1. Copy the examples and adjust them to your environment:

   ```bash
   cp .env.example .env
   cp compose.example.yaml compose.yaml
   ```

2. Edit `.env` locally. Never commit it — `.gitignore` already excludes it.
3. Validate the example, then start the stack:

   ```bash
   bash scripts/validate.sh compose.yaml
   docker compose config   # renders the effective configuration
   docker compose up -d
   docker compose ps
   ```

## Security notes

- Do not port-forward services directly from your router unless you fully
  understand the exposure. Prefer a VPN (e.g. WireGuard) for remote access.
- Keep the host OS, Docker and all images updated.
- Rotate any credential that was ever committed to Git, even briefly.
- See [SECURITY.md](SECURITY.md) for reporting security issues.

## Changelog and automation

Changes are tracked in [CHANGELOG.md](CHANGELOG.md) using Semantic
Versioning. CI/CD, security scanning and the automated release process are
documented in [docs/automation.md](docs/automation.md).

## License

MIT — see [LICENSE](LICENSE).
