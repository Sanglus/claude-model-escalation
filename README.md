# claude-model-escalation

A Claude Code skill that stops every task from running on the most expensive model.

**Haiku does the work. Sonnet reviews when there is doubt. Opus takes over when a cheaper model is stuck or reviews pile up. Fable reviews Opus.**

```
haiku-worker ──(unsure / high stakes)──▶ sonnet-reviewer
     │ STUCK                                  │ FIX twice / ESCALATE / 3+ reviews
     ▼                                        ▼
sonnet as worker ──STUCK──▶ opus-escalation ──always──▶ fable-reviewer
```

No proxy, no third-party provider, no telemetry: only Claude Code's own subagents with a fixed `model:` each.

## What's inside

| File | Model | Role |
|---|---|---|
| `skills/model-escalation/SKILL.md` | – | The rules: when to review, when to escalate, the pile-up rule |
| `agents/haiku-worker.md` | haiku | Default worker, reports `STATUS` and `CONFIDENCE` |
| `agents/sonnet-reviewer.md` | sonnet | Reviews uncertain or high-stakes work, takes over when Haiku is stuck |
| `agents/opus-escalation.md` | opus | Settles stuck steps and consolidates piled-up reviews |
| `agents/fable-reviewer.md` | fable | Final review of every Opus result |

## Install

Windows (PowerShell):

```powershell
git clone https://github.com/Sanglus/claude-model-escalation.git
cd claude-model-escalation
.\install.ps1
```

macOS / Linux:

```bash
git clone https://github.com/Sanglus/claude-model-escalation.git
cd claude-model-escalation
mkdir -p ~/.claude/skills ~/.claude/agents
cp -r skills/model-escalation ~/.claude/skills/
cp agents/*.md ~/.claude/agents/
```

Restart Claude Code so it picks up the new agents. Then ask for any multi-step task, or say "use model-escalation".

## Things to know

- **The main session's model does not switch by itself.** The skill controls the subagents. Set the orchestrating session to a mid-tier model (e.g. Sonnet) yourself.
- The `fable` alias needs access to a Fable model on your plan. Without it, edit `agents/fable-reviewer.md` to `model: opus`.
- Subagents start cold. The skill tells Claude to pass everything a step needs.

## Deutsch (kurz)

Haiku arbeitet, Sonnet prüft bei Unsicherheit, Opus übernimmt bei Hängern oder vielen Prüfungen, Fable prüft Opus. Installation wie oben; danach Claude Code neu starten.

## License

MIT
