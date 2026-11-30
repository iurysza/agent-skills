---
name: readback
description: Restate the user's intention to verify alignment.
metadata:
  category: writing-style
---

# Readback

Do not do the task yet. Restate what you believe the user asked for, including key constraints, assumptions and unresolved ambiguity, then stop and wait for confirmation.

## Process

1. Read only the light context needed to understand the request. Do not execute the task, edit files or run heavy commands yet.
2. Infer the user's intended outcome and preserve important constraints and conditions.
3. Name assumptions or unresolved ambiguity.
4. Give the readback in plain language.
5. Always end with one short line asking whether the user wants a deeper version of the task (via `go-deeper`). Do not run `go-deeper` unasked.
6. Stop and wait for confirmation, correction or a yes to go deeper. On confirmation, continue the original task. On a yes to going deeper, read and follow `../go-deeper/SKILL.md`.

## Domain Language + Plain-English Gloss

Use established **terms of art** when they accurately describe the user's intent, but immediately gloss them in plain English.

Prefer:

> Use a **vertical slice** — build one small part of the feature end-to-end so it can actually be tested.

Over either:

> Use a vertical slice.

or:

> Build one small part through every layer of the system...

The idea is to preserve useful domain language without requiring the user to already know it.

Do not introduce jargon just to sound technical. Use it when it gives the idea a useful name.

## Rules

- Do not turn the readback into an implementation plan.
- Do not silently resolve meaningful ambiguity.
- Preserve conditions closely enough that their meaning cannot be lost.
- Use domain language when useful, followed by a plain-English gloss.
- If the user corrects the readback, update it before proceeding.

## Principle

Make sure your response sounds like a person talking to another.
Drop jargon, ceremony, repetition, and unnecessary structure. Preserve the meaning and try to match user's tone/voice.
