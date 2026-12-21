# Automation: CI/CD, security scanning and releases

> **Status:** CI, Security and Release run from `.github/workflows/`.
> Branch protection, secret scanning and Dependabot are enabled in the
> repository settings. The sections below describe the configuration.

## Versioning and releases

- Semantic Versioning: `vMAJOR.MINOR.PATCH` tags (first release: `v0.1.0`).
- Every change is recorded in `CHANGELOG.md` under `[Unreleased]`; on
  release, that section becomes the new version with the release date.
- Pushing a `v*.*.*` tag triggers the release workflow below, which
  validates the examples, builds a tarball of the stack examples with a
  SHA-256 checksum and creates a GitHub Release with generated notes.

## `.github/workflows/ci.yml`

```yaml
name: CI
on:
  push:
    branches: [main]
  pull_request:
permissions:
  contents: read
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: ShellCheck
        run: shellcheck scripts/*.sh
      - name: Validate compose examples
        run: bash scripts/validate.sh
      - name: Render compose config
        run: docker compose -f compose.example.yaml config -q
      - name: Refuse tracked environment files
        run: |
          tracked="$(git ls-files | grep -E '(^|/)\.env($|\.)' | grep -v '\.env\.example$' || true)"
          test -z "$tracked" || { echo "$tracked"; exit 1; }
```

## `.github/workflows/security.yml`

```yaml
name: Security
on:
  push:
    branches: [main]
  pull_request:
  schedule:
    - cron: "17 5 * * 1"
permissions:
  contents: read
  security-events: write
jobs:
  codeql:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: github/codeql-action/init@v3
        with:
          languages: actions
      - uses: github/codeql-action/analyze@v3
  secrets:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: gitleaks/gitleaks-action@v2
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

## `.github/workflows/release.yml`

```yaml
name: Release
on:
  push:
    tags: ["v*.*.*"]
  workflow_dispatch:
    inputs:
      tag:
        description: "Vorhandenes Tag (z. B. v0.1.0), dessen Release-Assets erzeugt werden"
        required: true
        type: string
permissions:
  contents: write
jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          ref: ${{ inputs.tag || github.ref }}
      - name: Validate before release
        run: bash scripts/validate.sh
      - name: Build release artefacts
        env:
          TAG: ${{ inputs.tag || github.ref_name }}
        run: |
          version="${TAG}"
          mkdir -p dist
          tar -czf "dist/homelab-stack-${version}.tar.gz" \
            README.md LICENSE CHANGELOG.md SECURITY.md \
            compose.example.yaml .env.example scripts/
          cd dist && sha256sum *.tar.gz > checksums.txt
      - name: Create or update GitHub Release
        env:
          GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}
          TAG: ${{ inputs.tag || github.ref_name }}
        run: |
          assets=(dist/*)
          if gh release view "${TAG}" >/dev/null 2>&1; then
            gh release upload "${TAG}" "${assets[@]}" --clobber
          else
            gh release create "${TAG}" "${assets[@]}" \
              --title "Homelab-Stack ${TAG}" \
              --generate-notes
          fi
```

## Branch protection (owner setting)

Settings → Branches → add rule for `main`: require a pull request before
merging, require status checks (CI `validate`, Security `codeql`/`secrets`)
to pass, require branches to be up to date, block force pushes and
deletions. Also enable Settings → Security: Dependabot alerts and security
updates, secret scanning and push protection, and private vulnerability
reporting.
