# Contributing

Thanks for your interest in improving Homelab-Stack.

## Ground rules

- Never commit secrets, real hostnames, IP addresses of private systems or
  personal data. Use placeholders such as `example.local` and `change-me`.
- Keep examples secure by default: localhost bindings, dropped capabilities,
  `no-new-privileges`, no `privileged: true`, pinned image tags.
- Keep changes small and focused; one topic per pull request.

## Workflow

1. Fork the repository and create a branch from `main`.
2. Make your change and run `./scripts/validate.sh` if present.
3. If you touched a Compose example, also run `docker compose -f <file> config`.
4. Open a pull request describing what changed and why, including any
   security-relevant trade-offs.

## Commit messages

Use short, imperative summaries, e.g. `docs: clarify backup guidance` or
`feat: add hardened reverse-proxy example`.
