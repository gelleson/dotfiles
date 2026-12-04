# Toolchains

Read this before choosing a runtime, installing a tool, or running work on the Freedom desktop.

## This Mac

- Use project-pinned versions when present. For unpinned tools, check `mise registry` and `mise ls`. The Mac's global declarations are in `~/.dotfiles/home/.config/mise/config.toml`.
- Run tools from scripts and noninteractive shells with `mise exec -- <command>`.
- Use the `system-state` skill to change the tool inventory.

## Freedom desktop

- Run Linux-specific work over `tailscale ssh gelleson@gell-freedom`. Freedom runs Ubuntu x86-64.
- Read `~/.dotfiles-freedom/README.md` on the desktop before changing its packages or skills. The Mac checkout is `~/.dotfiles-freedom`.
- The Freedom checkout declares native packages in `packages/*.apt` and managed runtimes and CLIs in `home/.config/mise/config.toml`. Use `~/.local/bin/mise exec -- <command>` over noninteractive SSH.
- Use Cargo, Clippy, rustfmt, rust-analyzer, Nextest, and sccache for Rust development. Prefer existing project tasks and profiles when running builds or tests.
- Use Nmap for authorized network inventory, `tcpdump` or TShark for packet diagnostics, and `dig` or MTR for DNS and routing checks. Inspect existing captures and local service state first.
- Keep personal skill sources in `~/skills`. Use `npx skills` to install reviewed skills into the agent discovery directories. Freedom's README records its installed skill sources.
