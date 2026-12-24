# Dotfiles

Shared Home Manager settings and separate configurations for Justin's machines.

| Machine | Status | Configuration |
| --- | --- | --- |
| Laptop (`MacBook-Pro.local`, Intel macOS) | Migration target | [`hosts/laptop`](hosts/laptop) |
| iMac | Awaiting inspection; no changes or remote access planned | [`hosts/imac`](hosts/imac) |
| `lump` (NixOS Linux) | Offline; hardware and boot recovery pending | [`hosts/lump`](hosts/lump) |

## Layout

- `modules/home/`: shared packages, shells, editors, Git, terminal, and tmux.
- `modules/darwin/`: shared macOS settings and system packages.
- `hosts/laptop/`: laptop entry points, Touch ID sudo, and the existing Linux builder.
- `hosts/lump/`: preserved Linux configuration; missing hardware files are documented there.
- `nix/sources.json`: exact source revisions and hashes recovered from the working laptop.
- `default.nix`: explicit build targets using those pinned inputs.
- `docs/`: migration inventory and recovery instructions.

The root `home.nix` and `darwin-configuration.nix` remain compatibility entry
points for the laptop's existing symlinks. Root `configuration.nix` imports lump.
The root `config.nix` still supplies the existing `allowUnfree` preference.

## Check and build the laptop

From this checkout:

```sh
./bin/dotfiles status
./bin/dotfiles check
./bin/dotfiles build home
./bin/dotfiles build darwin
# Or build both:
./bin/dotfiles build all
```

`check` evaluates both targets. `build` produces results under
`.local/builds/` and does **not** activate them or change profiles. These commands
require access to the Nix daemon. Only the laptop is currently exported as a
build target.

Use these pinned build commands during migration. The ordinary `home-manager`
and `darwin-rebuild` commands can still select your newer channel versions.
The preserved inputs intentionally match the 2024 installation; updating them
is a separate maintenance task after the migration.

The source loader reuses the retained immutable store paths when available.
On another machine it fetches the same content from the recorded URLs and
verifies the hashes. Nothing imports the mutable `~/nixpkgs` checkout anymore.

## Migration and rollback

See [the migration record](docs/migration.md) for the current inventory,
validation results, rollback paths, and remaining work. Existing standalone
configuration files and broken links are listed there for later reconciliation.

Do not apply the laptop target to the iMac or lump. Those machines need their
own inspection before activation instructions or build targets are added.
