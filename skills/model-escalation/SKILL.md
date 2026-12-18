---
name: model-escalation
description: Route every step of a multi-step task through a model ladder instead of running everything on the most expensive model. Haiku does the work, Sonnet reviews it when there is doubt, Opus takes over when a cheaper model is stuck or when several reviews pile up, and Fable reviews Opus. Use for any task with more than one step (research, writing, coding, configuration, analysis), and whenever the user asks for cheaper, tiered or "right model for the job" work.
---

# Model escalation ladder

Run each step on the cheapest model that can do it well, check the result, and climb only when needed.

```
haiku-worker  ──(unsure / high stakes)──▶  sonnet-reviewer
     │                                          │
   STUCK                                  FIX twice, ESCALATE,
     │                                    or 3+ reviews on one task
     ▼                                          ▼
sonnet-reviewer as worker ──STUCK──▶  opus-escalation  ──always──▶  fable-reviewer
```

The four agents ship with this skill (`agents/*.md`). Each has a fixed `model:` in its frontmatter, so Claude Code runs it on that model no matter which model the main session uses.

## The rules

1. **Split the task into steps.** One step = one result you can check (one answer, one file, one config block).
2. **Default: `haiku-worker`.** Send every step there first. Give it the goal, the inputs, and what "done" looks like.
3. **Read the worker's status line.** Every agent ends with:
   `STATUS: DONE | UNSURE | STUCK` and `CONFIDENCE: high | medium | low`.
   - `DONE` + `high`, low-stakes step → accept, go on.
   - `UNSURE`, `CONFIDENCE` medium/low, or a high-stakes step (security, money, data loss, anything irreversible, anything the user will publish) → send the result to `sonnet-reviewer`.
   - `STUCK` → give the same step to the next tier up as worker (Haiku → Sonnet → Opus). Pass along what was tried.
4. **Read the reviewer's verdict:** `VERDICT: PASS | FIX | ESCALATE`.
   - `PASS` → accept.
   - `FIX` → send the reviewer's notes back to the worker once. A second `FIX` on the same step → escalate to `opus-escalation`.
   - `ESCALATE` → `opus-escalation`.
5. **Pile-up rule.** When one task has collected three or more Sonnet reviews (any verdict), stop reviewing step by step: hand all steps, results and reviews to `opus-escalation` for one consolidated judgment.
6. **Opus is always checked.** Every result from `opus-escalation` goes to `fable-reviewer` before it reaches the user. A `FIX` from Fable goes back to Opus once; a second `FIX` or an `ESCALATE` is reported to the user as an open problem, never hidden.
7. **Never skip a rung silently.** If a tier is unavailable (plan, quota, model access), say so and use the next one.
8. **Report the trail.** End the task with a short table: step, model that did it, model that checked it, verdict.

## What goes to which tier from the start

Start higher only when the step clearly needs it, and say why:

| Step type | Start at |
|---|---|
| Lookups, summaries, formatting, extraction, simple edits, file search | Haiku |
| Multi-file code changes, plans with trade-offs, careful writing | Haiku, with Sonnet review |
| Architecture, security design, legal/financial reasoning, ambiguous requirements | Opus (then Fable review) |

## Limits

- The main session's model does not change by itself. This skill controls the subagents. For the orchestrating session, pick a mid-tier model (for example Sonnet) yourself.
- Each subagent starts cold: put everything it needs into the prompt.
- Subagent calls cost latency. For a one-line answer, answer directly.
