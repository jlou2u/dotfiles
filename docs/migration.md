# Migration record

## Checkpoint

Commit `649dfcb` contains the Home Manager edits and staged Linux configuration
that existed before this reorganization. No refactor changes are in that commit.

Before editing, original repository files and a link/profile inventory were
also saved locally under `.local/migration-2026-12-23/`. That directory is
ignored by Git and is a local backup, not a replacement for the checkpoint.
It does not contain private keys, authentication stores, or shell histories.

## Existing GitHub configuration

While preparing the PR, fetching GitHub's default branch revealed that `main`
was 63 commits ahead of this laptop's original checkout. It already contains
a flake with the NixOS target `imac7`, including `nixos/`, `home-manager/`,
overlays, packages, and encrypted secrets. Its hardware module declares
`x86_64-linux`; its use on the physical iMac remains unverified.

Those files and `flake.lock` are preserved from `main`. The new laptop targets
coexist with that flake and use their own recovered inputs. The root
`config.nix` is retained because this laptop's existing symlink and the new
build entry point use it. Documentation and ignore rules cover both layouts.

## Working laptop baseline

| Component | Selected generation |
| --- | --- |
| Home Manager | `205`, selected March 1, 2024 |
| nix-darwin | `17`, selected February 13, 2024 |
| CPU / OS | `x86_64-darwin`, hostname `MacBook-Pro.local` |

Home Manager generation:

```text
/nix/store/j652nkgi8hkniwvvsvihykvamqra1wsc-home-manager-generation
```

macOS system generation:

```text
/nix/store/pdic9ql8wmxdg3ywdbzji4j5hlhskpdd-darwin-system-24.05pre556102.09ec6a0881e1+darwin4
```

Evaluating the pre-refactor files with the retained 2024 sources reproduced
both installed derivations exactly. The source archive metadata supplied the
Home Manager and nix-darwin commits; Nixpkgs recorded its own revision. Source
hashes were calculated over the unpacked trees and recorded in
`nix/sources.json`.

The user's active Nixpkgs channel now points at a 2026 version. It was not
rolled back or updated. The new build entry point selects its inputs explicitly.
No profiles, packages, daemon settings, or home-directory links are switched
by the build commands.

## Validation

Both reorganized laptop targets built successfully to the **same store paths**
as the selected Home Manager and nix-darwin generations above. Package merge
order and shell initialization order are explicitly preserved where moving
definitions into imported modules would otherwise reorder them. No activation
is necessary for this reorganization.

The immutable source URLs were also fetched independently with local store
reuse disabled; all three unpacked source trees matched their pinned hashes.
Evaluating both targets using only those fetched sources also reproduced the
installed derivations exactly.
The checkpoint was compared with the original backup, and lump's relocated
system configuration is byte-for-byte identical to the original.

This validates the laptop reorganization. It does not validate a package
upgrade, iMac setup, Linux build, or lump boot recovery.

## Configuration ownership

These source links already resolve into this checkout and remain supported:

| Existing path | Repository entry point |
| --- | --- |
| `~/.config/home-manager/home.nix` | `home.nix` -> `hosts/laptop/home.nix` |
| `~/.config/nixpkgs/home.nix` | Same compatibility entry point |
| `~/.nixpkgs/darwin-configuration.nix` | `darwin-configuration.nix` -> `hosts/laptop/darwin.nix` |
| `~/.config/nixpkgs/config.nix` | `config.nix` |

Home Manager owns the generated Bash, Fish, Neovim, Alacritty, tmux, direnv,
and Git configuration links. Their `/nix/store` targets are normal generated
outputs. The new modules retain the existing settings, including existing
user edits. The disabled Linux Ollama service is preserved in
`modules/home/linux.nix` for review during lump recovery.

Standalone files remain outside Home Manager: `~/.zshrc`, `~/.gitconfig`,
`~/.condarc`, `~/.docker/config.json`, and various application settings.
In particular, local Git signing and credential configuration must be
preserved when consolidating Git settings. No authentication material should
be copied into this repository.

## Known broken legacy links

| Path | Current problem |
| --- | --- |
| `~/.gitignore_global` | Points at missing `~/config/.gitignore_global`; Git still references it |
| `~/.config/nixpkgs/vimrc` | Points at a deleted repository file |
| `~/.tmux.conf` | Points at a removed old Home Manager generation |
| `~/.Xresources` | Points at a removed old Home Manager generation |
| `~/.config/flake8` | Points at a removed old Home Manager generation |

The current `~/.config/tmux/tmux.conf` link is valid. Its inherited reload
binding still references `~/.tmux.conf`; fix that binding as a separate,
reviewable behavior change. The old checkout's `.condarc` and
`docker_config.json` differed from the current standalone files and were not
managed. They were already removed on GitHub's `main` branch; their originals
remain available in Git history. No local standalone configuration is removed.

## Rollback

No activation is part of this initial reorganization. Building a candidate
does not replace either selected generation.

If a later Home Manager activation must be reversed, the baseline activation
script is:

```sh
/nix/store/j652nkgi8hkniwvvsvihykvamqra1wsc-home-manager-generation/activate
```

Home Manager activation also manages the user package profile. Capture a new
profile inventory immediately before any future switch: the current user
profile includes newer independently installed packages, so the 2024 baseline
alone is not a complete snapshot of today's user profile.

For a later nix-darwin switch, use the recorded generation and follow the
installed `darwin-rebuild --help` rollback procedure, checking the selected
system profile first. Keep the recorded generations available until migration
and rollback have been reviewed. Do not run garbage collection during that
process.

## Remaining migration work

- Review the organized modules; the laptop results match the installed outputs.
- Reconcile local Git and Zsh settings, then the broken legacy links.
- Inspect the iMac when physically available; no remote access is planned.
- Recover lump's missing hardware/boot files and its actual package inputs.
- Update old package inputs separately after the organization is validated.
