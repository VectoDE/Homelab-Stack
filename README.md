# Homelab-Stack

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/VectoDE/Homelab-Stack)](https://github.com/VectoDE/Homelab-Stack/releases)
[![CI](https://github.com/VectoDE/Homelab-Stack/actions/workflows/ci.yml/badge.svg)](https://github.com/VectoDE/Homelab-Stack/actions/workflows/ci.yml)
[![Security](https://github.com/VectoDE/Homelab-Stack/actions/workflows/security.yml/badge.svg)](https://github.com/VectoDE/Homelab-Stack/actions/workflows/security.yml)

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

## Versioning and releases

This project follows [Semantic Versioning](https://semver.org/): tags are
`vMAJOR.MINOR.PATCH` (first release `v0.1.0`). Every release is published as a
GitHub Release with generated notes plus a tarball of the stack examples and a
SHA-256 checksum file. All changes are listed in [CHANGELOG.md](CHANGELOG.md);
the full release process is described in [RELEASING.md](RELEASING.md).

- Releases: <https://github.com/VectoDE/Homelab-Stack/releases>
- Changelog: [CHANGELOG.md](CHANGELOG.md)

## Changelog and automation

Changes are tracked in [CHANGELOG.md](CHANGELOG.md) using Semantic
Versioning. CI/CD, security scanning and the automated release process are
documented in [docs/automation.md](docs/automation.md).

## Community

- Questions and ideas: [Discussions](https://github.com/VectoDE/Homelab-Stack/discussions)
- Notes and longer documentation: [Wiki](https://github.com/VectoDE/Homelab-Stack/wiki)

## License

MIT — see [LICENSE](LICENSE).
