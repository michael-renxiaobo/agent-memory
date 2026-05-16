# Hooks (opt-in)

> Semantic memory extraction. Replaces the v1 grep-based hooks (`capture-decision.sh` / `capture-bugfix.sh`) which produced empty stubs and had high false-positive rates.

## What it does

A `Stop` hook that runs at the end of each Claude Code session:
1. Reads the session transcript
2. Calls `claude -p` (headless) to ask Claude itself "what about this session is worth remembering long-term?"
3. If anything found, appends a structured entry to `agent-memory/local/developer.local.md` for review

**Why this is better than grep:**
- Claude judges semantically (no "不要紧" false positives)
- Captures actual context, not empty stubs
- Skips sessions where nothing was learned
- Costs a few cents per session, takes ~5 seconds

## Cost & latency

Per session: roughly $0.01–0.05 and 3–8 seconds at session end. Skip the hook if your sessions are very short or you don't want any per-session API cost.

## Install

1. Copy `extract-learnings.sh` into your project (anywhere; suggested: `agent-memory/hooks/extract-learnings.sh`)
2. Make it executable: `chmod +x agent-memory/hooks/extract-learnings.sh`
3. Add to `<project>/.claude/settings.json`:

```json
{
  "hooks": {
    "Stop": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash agent-memory/hooks/extract-learnings.sh"
          }
        ]
      }
    ]
  }
}
```

4. Make sure `claude` CLI is on your `$PATH` (it is by default if you installed Claude Code).

## Uninstall

Remove the hook entry from `settings.json`. Done.

## Privacy

- Runs entirely on your machine; transcript content is sent to Anthropic through the same `claude -p` you already use
- Output goes to `agent-memory/local/developer.local.md` which **must be in `.gitignore`** (the `agent-memory-init` skill ensures this)
- Never auto-commits anything
