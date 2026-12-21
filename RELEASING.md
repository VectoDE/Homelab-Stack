# Releases

Homelab-Stack nutzt [Semantic Versioning](https://semver.org/lang/de/)
(`MAJOR.MINOR.PATCH`) und GitHub Releases mit Tags `vX.Y.Z`.

## Ausgangslage

- `CHANGELOG.md` führt `[0.1.0] - 2026-12-17`; Tag `v0.1.0` und GitHub
  Release entstehen über `.github/workflows/release.yml` beim Push des Tags.
- Die Workflows für CI, Security und Release liegen in `.github/workflows/`.

## Welche Nummer steigt?

- **Patch** (`0.1.0` -> `0.1.1`): Bugfixes, Doku, kleine
  Compose-/Validator-Korrekturen ohne Verhaltensbruch.
- **Minor** (`0.1.0` -> `0.2.0`): neue Dienste/Module oder
  abwärtskompatible Erweiterungen. Vor `1.0.0` dürfen Minor-Releases
  brechende Änderungen enthalten; sie werden dann im Changelog und in
  den Release Notes ausdrücklich als **Breaking** markiert.
- **Major** (`0.1.0` -> `1.0.0`, danach `1.x` -> `2.0.0`): brechende
  Änderungen an Konfiguration, Pflicht-Variablen oder Datenpfaden.

## Ablauf

1. Änderungen unter `[Unreleased]` in `CHANGELOG.md` sammeln.
2. Release-PR: `[Unreleased]` in `[X.Y.Z] - YYYY-MM-DD` umbenennen,
   per PR nach `main` mergen (Checks grün, Review erfolgt).
3. Tag auf dem Merge-Commit setzen und pushen:
   `git tag vX.Y.Z && git push origin vX.Y.Z`.
4. GitHub Release aus dem Tag erstellen; Release Notes mit den
   Kategorien aus `.github/release.yml` generieren und prüfen.
5. Artefakte: GitHub hängt Source-Archive (`.zip`/`.tar.gz`) automatisch
   an. Niemals `.env`, Secrets, Backups oder Datenverzeichnisse als
   Release-Artefakt hochladen.

## Automatisierung und Owner-Schritte

- `.github/closed-issue-checkbox-guard.workflow.yml` liegt bereit und
  muss vom Owner als
  `.github/workflows/closed-issue-checkbox-guard.yml` aktiviert werden.
- Der Tag-Workflow (Compose- und Validator-Checks, Release-Erstellung) ist
  aktiv; Branch-Schutz für `main` ist eingerichtet.

Es werden keine kostenpflichtigen Dienste genutzt.
