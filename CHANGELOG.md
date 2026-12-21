# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project
uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- CI (`ci.yml`), security scanning (`security.yml`) and release
  (`release.yml`) workflows in `.github/workflows/`.
- README badges, a versioning/releases section and links to Discussions and
  the Wiki.

### Changed
- Release workflow can now be started manually for an existing tag and
  updates an existing release instead of failing when the release already
  exists.

## [0.1.0] - 2026-12-17

### Added
- Governance baseline: expanded README, SECURITY, CONTRIBUTING, Code of
  Conduct, `.gitignore` for secrets/data/backups, `.env.example` placeholders
  and Dependabot configuration.
- Hardened `compose.example.yaml` (localhost-only, pinned image, dropped
  capabilities, `no-new-privileges`, read-only root filesystem, resource
  limits) and `scripts/validate.sh` rejecting common security mistakes.
- Issue and pull request templates, `.editorconfig` and documented CI/CD,
  security-scanning and release automation (see `docs/automation.md`).
