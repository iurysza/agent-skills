---
name: go-deeper
description: >-
  Deepens the current task without expanding scope. Names expert blind spots,
  raw source material, specific methods or tools and an independent check, then
  rewrites the prompt. Use only when the user asks to go deeper or accepts an
  offer to do so.
metadata:
  category: writing-style
---

# Go deeper

Produce a deeper version of the current task, not a bigger one. Keep the same deliverable and constraints, and raise the rigor of the inputs, method and verification.

## Workflow

1. Identify the target task from the user's message, a prior readback or the active request. Restate it in one sentence. If no task is clear, ask what to deepen and stop.
2. Inspect relevant local files or context when available so your answers name real artifacts instead of guesses.
3. Answer four questions about this task in one to three concrete sentences each:
   1. What would a top practitioner in this field do here that the request does not ask for? Name the specific gap, not generic advice like "check edge cases".
   2. What rawest material would they start from instead of digested summaries or paraphrases? Name real files, logs, specs, history or primary sources. If the user already gave the rawest material, say so.
   3. Which specific methods and tools would they use? Prefer tools available in this environment and mark anything unavailable as optional.
   4. What, other than your judgment or the user's opinion, would show the result is right? Name an external, falsifiable check such as a test, reproduction, benchmark, schema check or primary-source audit.
4. Rewrite the prompt into one tight, self-contained request that asks for those exact improvements. Keep the original deliverable, scope and constraints intact.
5. Present the rewritten prompt as a standalone block and stop. Do not start the deeper work until the user confirms the rewrite, adjusts it or tells you to run it now.

## Guardrails

- Deeper means higher rigor on the same problem, not extra deliverables, adjacent refactors or nice-to-have sections. Every change in the rewrite must trace to one of the four answers.
- Do not invent depth. If the task is already mechanical or well-specified, or a question has no real gap, say so plainly.
- Write directly in plain English. Keep output to the target sentence, the four answers and the rewritten prompt, with no ceremony or extra sections.
