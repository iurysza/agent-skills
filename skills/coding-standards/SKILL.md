---
name: coding-standards
description: Non-default engineering standards for boundaries, explicit failure types, domain modeling, deep modules, and seam-based tests.
metadata:
  category: development
---

# Coding standards

Inspect the repository first and follow compatible local conventions; contain incompatible legacy patterns at the nearest boundary. Adapt these language-neutral rules to the repo's stack.

## Boundaries and types

- **Parse, don't validate:** Convert unknown or transport input into refined domain types at the edge (`unknown -> protocol -> parser -> domain`). Never validate and keep passing raw primitives.
- **Constrained domain types:** Model IDs, URLs, money, units, and valid states with explicit types or discriminated unions instead of boolean flags and nullable bags.
- **Type safety:** Avoid unchecked casts, forced null assertions, and suppressed lints. Where an escape hatch is unavoidable, isolate it and document the invariant in one line.

## Failures and effects

- **Expected failures are values:** Return explicit `Result`/error values for parsing, auth, config, I/O, and integration failures. Translate dependency exceptions inside the adapter that owns the dependency. Reserve throws/panics for defects and impossible states.
- **No secrets in errors or logs:** Include stable error categories and safe context, never credentials or raw tokens.
- **Functional core, imperative shell:** Keep business logic pure (pass clocks, randomness, and config as data) and keep I/O in thin edge shells.
- **Deep cohesive modules:** Dependencies point inward (domain knows no framework or SDK). Prefer substantial behavior behind narrow ports over pass-through wrappers or one-call-site abstractions.
- **Idempotency and transactions:** Retriable external mutations need explicit idempotency; never hold DB transactions open across network calls.

## Testing

- Test behavior through public seams in preference order: end-to-end entrypoints, integration boundaries, pure domain/property tests, then behavioral unit tests.
- Avoid mocking internal modules, testing private helpers, or asserting call counts. Mock external boundaries only.
