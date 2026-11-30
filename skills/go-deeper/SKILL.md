---
name: go-deeper
description: >-
  Use only when the user asks to go deeper, or says yes to the offer after a
  readback. Deepens the current task without making it bigger: four questions,
  then a rewritten prompt. Never run it by default.
metadata:
  category: writing-style
---
# Go deeper

Ask for a deeper version of the current task, not a bigger one. Run this only when the user says to go deeper, or accepts the offer that follows a readback. Do not run it unasked. Do not expand scope.

This is the prompt:

> I want a deeper version of this task, not a bigger one. Before rewriting it: (1) say what a top professional in this field would do here that I'm not asking for; (2) name the rawest material they would start from instead of what has already been digested for me; (3) name the specific methods and tools they would use; (4) say what, other than you or me, would show the result is right. Then rewrite my prompt to ask for exactly that.

## Steps

1. Restate the current task in one or two sentences, so the rewrite has a clear target.
2. Answer the four questions, briefly, about this task:
   1. What a top professional in this field would do here that the user is not asking for.
   2. The rawest material they would start from, instead of what has already been digested for the user.
   3. The specific methods and tools they would use.
   4. What, other than the agent or the user, would show the result is right.
3. Rewrite the user's prompt so it asks for exactly that. Deeper, not bigger. Do not add unrelated work.
4. Show the rewritten prompt. Do not start the deeper work until the user confirms the rewrite, or clearly says to just do it.

## Rules

- Do not go deeper by default.
- After a readback, the agent may offer this skill. Offering is not running it.
- Keep answers concrete. Name the material, the methods, the tools, and the independent check.
- Speak like a person. No ceremony, no extra structure beyond the four answers and the rewrite.
