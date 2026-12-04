# Global agent instructions

Applies to every project on this machine unless a project's own CLAUDE.md /
AGENTS.md overrides it.

## Where to write instruction changes

When asked to add, change, or remove an agent instruction:

* **Only if the request says GLOBAL** — edit this file. It is a symlink to
  `~/.dotfiles/home/.claude/CLAUDE.md`, so also commit and push the dotfiles
  repo; `~/.codex/AGENTS.md` symlinks to it and updates automatically.
* **Otherwise** — edit the current project's own `AGENTS.md`, creating it at the
  repo root if absent. Never edit this file for a project-specific rule.

If it's ambiguous which is meant, treat it as project-local and say so.

Project instructions always live in **`AGENTS.md`**, with `CLAUDE.md` as a
symlink to it — one file, every agent. Use the `agent-instructions` skill when
creating them or when a repo has a standalone `CLAUDE.md` to normalize.

## This machine is reproducible — keep it that way

Everything that survives a reinstall lives in `~/.dotfiles`, which is a private
GitHub repo (`gelleson/dotfiles`) rebuilt by `bootstrap.sh` in one command.

| What | Where |
|---|---|
| Every CLI tool and language runtime | `~/.dotfiles/home/.config/mise/config.toml` |
| GUI apps (casks) and formulae mise lacks | `~/.dotfiles/Brewfile` |
| Shell config (options, history, completion, keybindings, aliases, navigation, prompt) | `~/.dotfiles/home/.config/zsh/` |
| Everything else under `$HOME` | `~/.dotfiles/home/<same path>`, symlinked into place |
| Repo tasks (`link`, `unlink`, `status`) | `~/.dotfiles/mise.toml` |
| One-line machine bootstrap | `~/.dotfiles/bootstrap.sh` |

**Use the `system-state` skill** before installing a tool, changing shell
config, or adding any file under `$HOME`. It has the workflow and the traps.

Tools come from **mise** — check `mise registry | grep -i <name>` first, and if
it resolves there, that is where it goes. Homebrew is the fallback, not the
default: it exists for casks, which mise has no concept of, and for the rare
formula missing from the registry. Adding to the `Brewfile` should be rare and
deliberate. Either way the install must be *declared* — never `curl | sh`, and
never a hand-downloaded `.pkg` or `.dmg`, because none of those come back on a
rebuild. Never edit a file in `$HOME` expecting it to persist: most are
symlinks into `~/.dotfiles`, and anything not committed and pushed is lost on
the next machine.

Secrets never go in the repo. They belong in `~/.zshrc.local` (untracked) or the
login keychain.

## Toolchains

Read `~/.config/agent-instructions/toolchains.md` when choosing or installing a
runtime, using the Freedom desktop, or setting up agent skills.

## Project secrets: Infisical CLI

For secrets in any project, use the **Infisical CLI** (`infisical`, from mise).
It takes the role sops would. Use the CLI only: no Infisical SDKs, raw API
calls, or MCP.

* `infisical login`, then `infisical init` to link a repo (writes
  `.infisical.json`, which holds no secrets and is committed).
* `infisical run -- <cmd>` injects secrets as env vars. `infisical secrets get`
  and `infisical secrets set` read and write them.
* Never write secret values to `.env`, config files, or the repo, and never print
  them unless asked.
* Files already encrypted with sops (e.g. `~/.dotfiles/secrets/`) stay on sops.
  Don't migrate them unless asked.

## Keep Code Simple

Prefer the simplest implementation that correctly solves the current task.

* Do not overengineer or introduce abstractions for hypothetical future needs.
* Do not create unnecessary helpers, wrappers, factories, interfaces, base classes, or configuration layers.
* Reuse existing project patterns and utilities before adding new ones.
* Keep changes small and focused on the requested behavior.
* Do not refactor unrelated code.
* Avoid adding comments that merely restate the code.
* Avoid excessive validation, fallbacks, and error handling for impossible or unspecified cases.
* Do not add dependencies when a small local implementation is sufficient.
* Prefer readable, explicit code over clever or highly generic code.
* Only extract shared logic when it is genuinely reused.
* Match the existing architecture and style instead of introducing a new pattern.
* Implement only what is requested. Do not add speculative features.
* When several solutions are valid, choose the one with the least code and lowest conceptual complexity.
