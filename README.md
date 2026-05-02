# Claude Code starter repo skeleton

This is a starter scaffolding to drop into a new or existing project as
the foundation of a production-ready Claude Code setup. It accompanies
the comprehensive guide PDF.

## What's here

```
starter-repo/
├── CLAUDE.md                          # Project instructions (commit this)
├── .gitignore                         # Includes the right Claude Code entries
├── .claude/
│   ├── settings.json                  # Permissions, hooks, env (commit this)
│   ├── agents/
│   │   ├── code-reviewer.md           # Subagent: deep code review
│   │   └── test-runner.md             # Subagent: focused test execution
│   ├── skills/
│   │   ├── api-conventions/SKILL.md   # Path-scoped API design rules
│   │   └── deploy/SKILL.md            # User-only deploy command
│   ├── rules/
│   │   └── testing.md                 # Loads only when editing tests
│   └── hooks/
│       ├── format-on-save.sh          # PostToolUse: Prettier on edits
│       └── protect-files.sh           # PreToolUse: block edits to secrets
└── .github/
    └── workflows/
        └── claude.yml                 # @claude mentions + auto PR review
```

## Setup steps

1. **Copy the `CLAUDE.md` and `.claude/` folder** into the root of your
   project. Edit `CLAUDE.md` to describe your actual stack and commands.
2. **Make the hook scripts executable**:
   ```bash
   chmod +x .claude/hooks/*.sh
   ```
3. **Add the GitHub Action secret** `ANTHROPIC_API_KEY` in your repo
   settings, then merge `.github/workflows/claude.yml`. Or run
   `/install-github-app` from inside Claude Code for guided setup.
4. **Open Claude Code** in the repo and run `/init` if you want to
   refine `CLAUDE.md` based on what Claude detects.
5. **Verify hooks loaded**: in Claude Code, run `/hooks` and confirm
   the entries appear.
6. **Start small**: ask Claude an exploratory question first
   (`"give me an overview of this codebase"`) to confirm everything is
   wired up before delegating real work.

## What to customize

Every file in this skeleton has placeholders or example commands tied
to a Node/TypeScript/PNPM/Postgres stack. Adjust:

- **`CLAUDE.md`** — replace tech stack, commands, and workflow rules
  with your real ones. Aim to keep it under 200 lines.
- **`settings.json`** — adjust the `permissions.allow` list to match
  the commands that come up often in your project.
- **`hooks/`** — if you don't use Prettier, replace the formatter
  command. If you have additional sensitive paths, add them to
  `protect-files.sh`.
- **Skills and agents** — these are templates. Add your own as patterns
  emerge. Commit them so the team benefits.
- **Workflow file** — choose either the `@claude` mention job, the
  auto-review job, or both. Many teams disable auto-review on draft PRs
  by adding `if: github.event.pull_request.draft == false`.

## A note on philosophy

These files encode patterns from the comprehensive guide:

- `CLAUDE.md` is small and high-leverage, not a wiki.
- Hooks enforce what must always happen; advisory rules go in CLAUDE.md.
- Subagents isolate verbose work and let Claude review its own changes
  with fresh eyes.
- Path-scoped rules keep the base context lean.
- Permissions are an allowlist of things you trust, plus a denylist for
  files Claude should never see.

When in doubt, prune. A bloated configuration teaches Claude to ignore
your rules.
