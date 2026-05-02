---
paths:
  - "**/*.test.ts"
  - "**/*.test.tsx"
  - "**/__tests__/**"
---

# Testing rules

These rules load only when Claude reads test files, so the main
`CLAUDE.md` stays focused on production code.

## Framework

- Unit and integration tests: **Vitest**.
- E2E: **Playwright** (in `e2e/` only — do not mix into unit suites).
- Mocks: **vi.mock()**. Do not pull in `jest`-style anything.

## Conventions

- Test file lives next to source: `foo.ts` ↔ `foo.test.ts`.
- One `describe` per public export; nested `describe` for grouped cases.
- Test names read as sentences: `it("returns null when input is empty")`,
  not `it("test_empty_input")`.

## What to test

- **Behavior, not implementation.** A test that breaks when refactoring
  internals (without changing observable behavior) is a bad test.
- **Edge cases the code handles.** If a function has a null check, prove
  the null path. If it has retry logic, prove the retry fires.
- **The unhappy path** at least as carefully as the happy path.

## What NOT to do

- Do not add tests purely to raise the coverage number.
- Do not snapshot React components without a clear reason — snapshots
  rot and get rubber-stamped on update.
- Do not test third-party libraries.
- Do not write tests against private functions; test through the public
  API of the module.

## Running tests

- Single file: `pnpm test path/to/file.test.ts`
- Single test: `pnpm test path/to/file.test.ts -t "name fragment"`
- Watch mode: `pnpm test --watch` (interactive only — do not run in CI)
