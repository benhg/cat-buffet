# Repository Guidelines

## Project Structure & Module Organization
This repository is currently empty (aside from `.git` and this guide). When adding code, keep a simple, predictable layout:
- `src/` for application/library code.
- `tests/` for automated tests.
- `scripts/` for developer tooling.
- `assets/` for static files (images, fixtures, etc.).
If a different structure makes more sense, document it in `README.md` and keep related files grouped together.

## Build, Test, and Development Commands
No build, run, or test commands are defined yet. Once you add tooling, document the exact commands here and in `README.md`. Examples of what to include:
- `npm run build` — compile production assets.
- `npm test` — run the full test suite.
- `npm run dev` — start a local development server.

## Coding Style & Naming Conventions
There is no established style yet. When introducing a language or framework:
- Match community defaults (e.g., 2 spaces for JS/TS, 4 for Python).
- Prefer clear, descriptive names (`user_profile.ts`, `test_auth_flow.py`).
- Add a formatter/linter early (e.g., Prettier, Black, gofmt) and keep it in CI.

## Testing Guidelines
No testing framework is configured. If you add tests, standardize:
- Test locations (e.g., `tests/` or `src/**/__tests__/`).
- Naming (e.g., `*_test.py`, `.spec.ts`).
- How to run (single test vs. full suite).

## Commit & Pull Request Guidelines
There is no commit history to infer conventions. Use concise, imperative commit messages (e.g., "Add initial API scaffolding"). For pull requests:
- Describe the change, rationale, and testing performed.
- Link relevant issues.
- Include screenshots or logs for UI/CLI changes.

## Security & Configuration Tips
Do not commit secrets. Add `.env` to `.gitignore` if you introduce local configuration. Provide sample files like `.env.example` with safe defaults.
