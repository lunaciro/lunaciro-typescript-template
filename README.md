# lunaciro-typescript-template

A bare TypeScript starting point for Lunaciro projects: pnpm, strict TypeScript, ESLint, Prettier, Vitest, git hooks (lefthook + gitleaks), and CI with security scanning. No framework, so it works as the base for Next.js, React, or Vite projects.

## Use this template

1. Click **Use this template** on GitHub (or `gh repo create <name> --template lunaciro/lunaciro-typescript-template --public`).
2. Follow the [new-repo setup guide](https://github.com/lunaciro/lunaciro-developer-resources/blob/main/docs/new-repo-setup.md): repo settings, branch ruleset, signed commits, Snyk.
3. **Choose a license** for your project and replace `LICENSE` (this template's own MIT-0 license is not stamped onto your project). Update `package.json` `name` and `private`.
4. Replace the placeholders:
   - `.github/CODEOWNERS` (set to the owners of your repo)
   - `SECURITY.md` (confirm the reporting channel)
   - `src/` (the example `greet` function and test)

## Local setup

Requires Node (see `.nvmrc`), pnpm (pinned in `package.json`), and [gitleaks](https://github.com/gitleaks/gitleaks).

```sh
pnpm install   # also installs the git hooks via lefthook
pnpm check:tools
```

macOS: `brew install gitleaks`. Linux: Homebrew on Linux or a release binary (see `scripts/check-tools.sh`).

## Scripts

| Script                             | What it does              |
| ---------------------------------- | ------------------------- |
| `pnpm typecheck`                   | `tsc --noEmit`            |
| `pnpm lint` / `pnpm format:check`  | ESLint / Prettier check   |
| `pnpm format`                      | Prettier write            |
| `pnpm test` / `pnpm test:coverage` | Vitest                    |
| `pnpm build`                       | Compile `src/` to `dist/` |

## Hooks and CI

Hooks give fast feedback; **CI is the enforcement**. pre-commit runs gitleaks, lint and format on staged files; pre-push runs typecheck and tests. CI jobs (use these names as required status checks): `check`, `gitleaks`, `codeql`, `dependency-review`, `audit`, and `snyk` (skipped until a `SNYK_TOKEN` secret exists; don't make it a required check until then).

## Intentional placeholders

`.github/CODEOWNERS`, `SECURITY.md` contact, and the `LICENSE` choice for your own project.

## Adding a framework

See the "adding a framework" section of the setup guide.
