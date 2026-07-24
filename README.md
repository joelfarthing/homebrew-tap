# Joel Farthing's Homebrew tap

This tap provides versioned Homebrew formulae for Joel Farthing's public projects.

## Codex Process Jobs

[Codex Process Jobs](https://github.com/joelfarthing/codex-process-jobs) lets Codex detach long-running local commands, release the assigning turn, and return conversationally when the process finishes.

> **Deprecated July 24, 2026:** Homebrew distribution is frozen at CPJ 0.2.2
> and will not receive later releases. Install and update Codex Process Jobs
> through the OpenAI Plugins Directory instead.

Existing Homebrew users should let tracked jobs finish, remove the personal CPJ
provider, run `brew uninstall codex-process-jobs`, restart Codex, and install
**Codex Process Jobs** from the Plugins Directory. After the directory
installation, restart or reload Codex, review `/hooks`, and verify a harmless
job in a fresh task.

The 0.2.2 formula remains available during Homebrew's warning-stage deprecation
to avoid breaking existing installations abruptly. See the project's
[migration guide](https://github.com/joelfarthing/codex-process-jobs#migrating-from-the-deprecated-homebrew-provider)
for the complete provider-removal and verification flow.
