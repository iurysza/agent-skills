# Skills

Skills I use with coding agents for engineering, design, writing, and media. Every skill works on its own.

[![skills.sh](https://skills.sh/b/iurysza/agent-skills)](https://skills.sh/iurysza/agent-skills)

## Install

```bash
npx skills@latest add iurysza/agent-skills
# or
gh skill install iurysza/agent-skills --all --agent universal --scope user
```

Install one skill by name:

```bash
npx skills@latest add iurysza/agent-skills --skill better-ui
# or
gh skill install iurysza/agent-skills better-ui --agent universal --scope user
```

Use any skill name from the list below. Installs follow `main`. There are no versioned releases.

## Use in a repo

To install the whole catalog on a cloud box or CI runner, run:

```bash
curl -fsSL https://raw.githubusercontent.com/iurysza/agent-skills/main/scripts/bootstrap.sh | bash
```

It writes to `~/.agents/skills`, `~/.cursor/skills`, `~/.claude/skills` and `~/.codex/skills`. It does not write into the repo. Set `AGENT_SKILLS_REF` to pin a ref.

## Category metadata

Each skill sets one `metadata.category`, such as `development`, `visual-media` or `writing-style`. Launchers can use it to group skills.

## Included skills

### Development workflows

| Skill | Invocation | Description |
| --- | --- | --- |
| [`architecture-knowledge-base`](skills/architecture-knowledge-base/SKILL.md) | model-invoked | Create source-backed architecture docs shaped around the codebase and its readers. |
| [`brainstorming`](skills/brainstorming/SKILL.md) | model-invoked | Explore and approve a design direction before implementation. |
| [`coding-standards`](skills/coding-standards/SKILL.md) | model-invoked | Language-neutral correct-by-construction engineering standards. |
| [`decision-room`](skills/decision-room/SKILL.md) | model-invoked | Compare competing arguments through topic-specific voices and test what survives. |
| [`domain-modeling`](skills/domain-modeling/SKILL.md) | model-invoked | Maintain domain language, diagrams, and durable decisions under `ai-artifacts/`. |
| [`goal`](skills/goal/SKILL.md) | user-invoked | Execute an approved goal package. |
| [`implicit-state-machines`](skills/implicit-state-machines/SKILL.md) | model-invoked | Find implicit, ad hoc, and explicit state machines, map how they interact, model the riskiest in TLA+, and recommend where explicit machines pay off. |
| [`setup-goal`](skills/setup-goal/SKILL.md) | model-invoked | Extract intent and produce an approved execution package. |
| [`shift-left`](skills/shift-left/SKILL.md) | user-invoked | Fix an error you caught, then add the earliest check that would have caught it and prove the check fails without the fix. |
| [`skill-cleaner`](skills/skill-cleaner/SKILL.md) | model-invoked | Audit skill roots, duplicates, usage, and prompt cost. |
| [`tech-spec`](skills/tech-spec/SKILL.md) | user-invoked | Produce a typed call-stack architecture handoff. |
| [`tool-install`](skills/tool-install/SKILL.md) | model-invoked | Safely install or update tools. |
| [`type-breakdown`](skills/type-breakdown/SKILL.md) | user-invoked | Trace a code path through its types, effects, and errors. |

### Design

| Skill | Invocation | Description |
| --- | --- | --- |
| [`article-explainer`](skills/article-explainer/SKILL.md) | model-invoked | Turn an article or paper into one self-contained HTML explainer built around a scroll-built diagram. |
| [`better-ui`](skills/better-ui/SKILL.md) | model-invoked | Polish interface surfaces, motion, icons, and micro-interactions. |
| [`collaborative-design-studio`](skills/collaborative-design-studio/SKILL.md) | model-invoked | Build a self-contained HTML studio of 3 to 6 finished design options in real context so the user can pick one fast. |
| [`design-decision-log`](skills/design-decision-log/SKILL.md) | user-invoked | List the taste and design decisions made during implementation that the prompt left open, with the alternatives considered. |
| [`frontend-design`](skills/frontend-design/SKILL.md) | model-invoked | Give new or reworked UI a deliberate visual direction instead of a templated look. |
| [`interactive-explainer`](skills/interactive-explainer/SKILL.md) | model-invoked | Build a playable HTML explainer for a tool or system, with a live model and a try-it lab. |
| [`ui-unslop`](skills/ui-unslop/SKILL.md) | model-invoked | Build or review app screens against a 10-point checklist of AI-generated UI tells. |

### Writing

| Skill | Invocation | Description |
| --- | --- | --- |
| [`bro`](skills/bro/SKILL.md) | user-invoked | Restate a response plainly, turn a review into a casual reply, or proofread supplied text. |
| [`declutter`](skills/declutter/SKILL.md) | model-invoked | Write self-contained messages, summaries, reports, and status updates for a low-context reader. |
| [`go-deeper`](skills/go-deeper/SKILL.md) | user-invoked | Deepen a task without expanding scope through four diagnostic questions and a rewritten prompt. |
| [`pr-description`](skills/pr-description/SKILL.md) | model-invoked | Write concise, self-contained PR descriptions with concrete verification proof. |
| [`readback`](skills/readback/SKILL.md) | model-invoked | Restate the user's intended outcome and constraints before work begins, then offer `go-deeper`. |
| [`technical-writing`](skills/technical-writing/SKILL.md) | model-invoked | Apply layered standards to technical documentation and engineering prose. |
| [`writing`](skills/writing/SKILL.md) | model-invoked | Plain English for all prose: no AI tells, GOV.UK style, four-part stakeholder updates. |

### Media

| Skill | Invocation | Description |
| --- | --- | --- |
| [`audio-transcribe`](skills/audio-transcribe/SKILL.md) | model-invoked | Transcribe local audio with Gemini. |
| [`chatgpt-imagegen`](skills/chatgpt-imagegen/SKILL.md) | model-invoked | Generate and edit images with OpenAI. |
| [`gemini-tts`](skills/gemini-tts/SKILL.md) | model-invoked | Turn text and Markdown into spoken MP3 audio. |

## Check

```bash
./scripts/check.sh
```

MIT licensed. See [third-party notices](THIRD_PARTY_NOTICES.md).
