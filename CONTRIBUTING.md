# Contributing

## Add or change a skill

1. Put it under `skills/<kebab-case-name>/SKILL.md`.
2. Match the frontmatter name to the directory.
3. Describe what it does and when it should trigger. If only the user may invoke it, add `disable-model-invocation: true`.
4. Use relative paths for bundled files.
5. Record copied or adapted material in `THIRD_PARTY_NOTICES.md`.
6. Run `./scripts/check.sh`.

The repository tracks a rolling `main` branch and does not publish versioned releases.
