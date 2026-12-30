# Fintoc CLI

## Project
- Node.js CLI tool, ESM (`"type": "module"`)
- TypeScript, bundled with tsup to `dist/index.js`
- Runtime deps: commander, fintoc, smol-toml, @inquirer/prompts, es-toolkit, ws, zod

## Commands
- `make` — list local commands offline
- `make setup` — install locked dependencies with npm (Node.js ^22.13.0 or >=24)
- `make build` — build to dist/
- `make test-file FILE=src/__tests__/index.test.ts` — build and run one test file
- `make lint` — ESLint + Prettier check
- `make lint-fix` — auto-fix lint + format
- `make typecheck` — type-check without emitting

## Structure
- `src/index.ts` — entry point, Commander setup
- `src/commands/` — one file per command
- `src/resources/` — resource registry + command factory
- `src/lib/` — shared utilities (auth, config, output, errors)
- `src/types.ts` — shared type definitions
- `src/**/__tests__/` — Vitest tests, colocated with source files
- `.agents/skills/` — agent skills, shared by Codex and Claude Code (`.claude/skills` links here)

## Conventions
- ESLint config uses `@antfu/eslint-config` (same as dashboard)
- Prettier runs as ESLint rule (no separate .prettierrc)
- No semicolons, single quotes, printWidth 100
- `no-console: error` — use proper output utilities instead

## Releases
Merging a PR to `main` with a `release:patch`, `release:minor` or `release:major` label
publishes a release, with notes from the PR's `## Release notes` section (see `RELEASE.md`).
Do not bump the version in feature PRs.

Pick one label by what CLI users get:

- `release:minor`: new commands, verbs or flags.
- `release:patch`: fixes to existing behavior, with no new public surface.
- `release:major`: removes or changes a command or flag incompatibly. `backward-compat.test.ts` blocks these, so agree on it with the team first.
- No label: changes CLI users don't get, such as tests, CI, docs or agent files.

Write `## Release notes` in English for CLI users: one bullet per change, naming what changed
(command, verb, flag or error), without internal details.
