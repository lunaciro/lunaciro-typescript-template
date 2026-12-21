# Project notes for AI assistants

- Commands: `pnpm typecheck`, `pnpm lint`, `pnpm format:check`, `pnpm test`. All must pass before a change is done.
- A human reviews and signs off on every change. Explain what you changed and why; do not hide uncertainty.
- Never put secrets, tokens, or personal data in code, commits, prompts, or logs. gitleaks runs on commit and in CI.
- Do not weaken lint, type, hook, or CI settings to make a change pass. Fix the cause or ask.
- Keep changes small and focused; add or update tests with behavior changes.
