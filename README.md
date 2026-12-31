# claude-model-escalation

A Claude Code skill that stops every task from running on the most expensive model.

**Haiku does simple, separable steps. Sonnet checks every Haiku result. Opus checks the combined result at the end. Fable steps in for high stakes.**

```
haiku-worker / web-researcher ──every result──▶ sonnet-reviewer ──all results together──▶ opus-escalation ──(high stakes, or Opus did the work)──▶ fable-reviewer
```

Short questions and closely connected work are done directly, without the ladder.

No proxy, no third-party provider, no telemetry: only Claude Code's own subagents with a fixed `model:` each.

## What's inside

| File | Model | Role |
|---|---|---|
| `skills/model-escalation/SKILL.md` | – | The rules: when to hand over, who checks what, when to escalate |
| `agents/haiku-worker.md` | haiku | Does separable steps on files and given inputs (lookup, summary, draft), reports `STATUS` and `CONFIDENCE` |
| `agents/web-researcher.md` | haiku | The only agent with web access, and it cannot read files |
| `agents/sonnet-reviewer.md` | sonnet | Checks every Haiku result, takes over when Haiku is stuck |
| `agents/opus-escalation.md` | opus | Final check of all collected results, settles stuck steps |
| `agents/fable-reviewer.md` | fable | Checks high-stakes results and steps Opus did itself |

## Web and files stay apart

An agent that reads your files should not browse freely: a web page can carry hidden instructions, and a search can carry data out. So only `web-researcher` has web tools, and it has no file access. The other agents lose `WebSearch` and `WebFetch`. This does not block a shell or browser connector; the agents are only told not to use them for the web.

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

Haiku erledigt abtrennbare Schritte, nur `web-researcher` sucht im Netz und sieht dafür keine Dateien, Sonnet prüft jedes Haiku-Ergebnis, Opus prüft das Gesamtergebnis, Fable prüft bei hohem Einsatz. Installation wie oben; danach Claude Code neu starten.

## License

MIT
