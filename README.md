# Joel Farthing's Homebrew tap

This tap provides versioned Homebrew formulae for Joel Farthing's public projects.

## Codex Process Jobs

[Codex Process Jobs](https://github.com/joelfarthing/codex-process-jobs) lets Codex detach long-running local commands, release the assigning turn, and return conversationally when the process finishes.

Install the command-line release on macOS or Linux:

```bash
brew install joelfarthing/tap/codex-process-jobs
```

Then run the plugin installer's read-only preview:

```bash
codex-process-jobs install
```

Review the plan and explicitly choose the optional agent-policy scope (`global`, `project`, or `none`) before applying it. Homebrew itself does not modify Codex configuration or any `AGENTS.md`.

See the project's [installation guide](https://github.com/joelfarthing/codex-process-jobs#installation) for the complete preview, consent, restart, and hook-approval flow.
