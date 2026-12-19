---
name: implicit-state-machines
description: >-
  Use when investigating a codebase the way Tobi Lütke described: find every
  implicit, ad hoc, and explicit state machine, reverse-engineer its real
  behavior, map how machines interact, then model the riskiest in TLA+ and
  recommend where explicit machines or formal verification pay off most. Report
  only; do not change product code unless asked.
metadata:
  category: development
---
# Implicit state machines

Source for the method: Tobi Lütke on the David Senra podcast, 22 Nov 2026, [Jensen Huang, AI & Why Founders Are Irreplaceable](https://www.davidsenra.com/episode/tobi-lutke-2). He said to ask an agent to find all implicit state machines in a codebase, make the ad hoc ones explicit, then make a TLA+ model so every case is specified. Roger Morris wrote it up as a standalone prompt ([his post](https://x.com/realrogermorris/status/2127197281669599704)), included verbatim at the end. This skill does that investigation and reports. It does not rewrite the code.

This is an investigation. Do not edit product code, add enums, or check in specs unless the user asked. Write notes and specs in a scratch folder outside the repo. The goal is to understand the system before deciding how to improve it.

## 1. Scope

If the user named a module, package, or flow, start there. Otherwise cover the repo, and skip vendored, generated, and build output. Record the commit hash.

## 2. Find the machines

A state machine is any place where the system's next legal action depends on which situation it is in now. Search for both kinds. Reverse-engineer behavior from the implementation; use docs and comments only as a statement of intent to compare against.

Explicit:

- Enums, sealed types, or status string unions that a `when`/`switch`/if-chain dispatches on
- Named state pattern, reducers, xstate or similar charts, workflow or order-status fields
- Documented lifecycle comments that list phases

Implicit or ad hoc:

- Two or more booleans, nullables, or optionals that together mean a phase (`paid && !shipped`, `token != null && !confirmed`)
- Status stored as free strings, ints, or magic numbers, compared in scattered ifs
- The same entity's lifecycle enforced in more than one function, class, or layer (UI, domain, database, jobs)
- Retry, error, loading, and cancel flags that change what later code may do
- Null, missing row, or default value used as a hidden state
- Concurrency: locks, queues, in-flight flags, and "only one of these should run" comments
- Persistence that can resume in the middle of a flow (saved state, outbox, pending rows, migrations)

Prefer reading the real control flow over names. A field called `status` is not automatically a machine, and a pair of booleans often is one.

## 3. Make each machine explicit on paper

For every machine, write:

- Name, purpose, and the domain it belongs to
- Whether it is explicit, implicit, or mixed
- The states the code can actually be in, including combinations the author probably did not name
- The transitions, and the events and conditions that trigger each one, with the code paths that perform it
- Invariants that must hold, and whether any code enforces them
- Where the state is represented, where it is persisted, and every place it is mutated
- Who else can change the underlying data (other threads, jobs, other services, the database)
- Invalid, ambiguous, unreachable, or unhandled states
- Race conditions, concurrency issues, and partial failures (a crash or error between two writes)
- Discrepancies between intended behavior (docs, comments, names, tests) and actual behavior

Where several flags encode one phase, write the phase names and the flag combinations that mean each phase. List combinations the code can reach that match no intended phase.

Do not "fix" the code to make it explicit. The report is the explicit form.

## 4. Map the interactions

List where machines depend on each other: one machine's transition gated on another's state, shared records, events that fan out, jobs that move several machines at once. For each interaction, note emergent complexity or failure modes that neither machine shows alone, such as two machines that can disagree, deadlock, or leave a record stuck after a partial failure.

## 5. Rank, then model the ones that matter

Rank by consequences for correctness, reliability, and architectural simplicity: money, checkout or order flow, auth, data loss, stuck or unrecoverable records, concurrent writes, and machines whose ad hoc shape makes the code hard to reason about. Take the top few, not all of them. Say which you skipped and why.

For each chosen machine, write a TLA+ spec of what the code actually does, not of an idealized version:

- Variables for the real state (including the flag combinations, not a cleaned-up enum the code does not have)
- Actions that match real code paths, including failure, retry, cancel, and concurrent callers when those exist
- Invariants for what must never happen, taken from the code's own checks, comments, tests, or the user's stated rules. Never weaken an invariant to make the model pass.

Keep the model small enough to check. If a TLA+ checker is available, run the spec. Use the `statechart` skill to run TLC and to read counterexamples. If no checker can run, say so, and walk the unspecified transitions by hand. Label those findings as reasoned, not checked.

If the user asked for understanding only (as in the prompt at the end), skip writing specs and go straight to recommendations in step 7.

A model that finds nothing is unfinished until you have looked for missing transitions, missing states, and invariants the code never stated.

## 6. Treat each finding as a hypothesis

For every unspecified case or invariant break:

- Cite the code that allows it
- Describe the path in the code's words
- Check whether tests, a type, or a database constraint already forbid it
- If you can, show it with a test or a dry read of the path. Do not change product code to do that
- Say whether you confirmed it, or only the model or the reading suggests it

Do not count guessed bugs as bugs. Tobi's "a thousand bugs" is his claim about code they pointed this at, not a result this skill is supposed to invent.

## 7. Report

Lead with what you found. Then:

- Inventory: each machine, explicit or implicit, where it lives, how sure you are
- The explicit description of the important ones (states, transitions, invariants, illegal combinations)
- Interactions between machines and the failure modes they create
- Findings, prioritized by consequence, each with code cites and confirmed vs suggested
- Specs written, whether they were model-checked, bounds, and what the model leaves out
- Recommendations: where making a machine explicit in code, or adding TLA+ verification, would give the most leverage, and why
- What you did not cover

Offer to make the machines explicit in code, or to keep the TLA+ specs, only if the user wants that next step.

## Appendix: the standalone prompt

Roger Morris's version, verbatim. Paste it to an agent when you want the understanding pass only.

```
Identify all implicit and explicit state machines in our codebase.

Reverse-engineer the actual behavior of the system from its implementation, rather than relying exclusively on documentation or intended behavior.

For each state machine, identify:
- Its purpose and domain.
- All possible states and transitions.
- Events and conditions that trigger transitions.
- Invariants that must hold.
- Where state is represented, persisted, and mutated.
- Invalid, ambiguous, unreachable, or unhandled states.
- Potential race conditions, concurrency issues, and partial failures.
- Discrepancies between intended and actual behavior.

Identify how these state machines interact and where their interactions introduce emergent complexity or failure modes.

Prioritize findings by their consequences for system correctness, reliability, and architectural simplicity.

Recommend where making state machines explicit or introducing formal verification through TLA+ would provide the greatest leverage.

Do not modify the codebase yet. The objective is to deepen our understanding of the system before deciding how to improve it.
```
