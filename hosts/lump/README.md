# lump

This NixOS Linux machine is offline and reportedly does not boot. Its original
system configuration is preserved in `configuration.nix`; root
`../../configuration.nix` forwards here for compatibility. `home.nix` records
the intended shared Home Manager entry point, but has not been validated on
Linux. No executable lump target is exported from `../../default.nix` yet.

Before evaluating or rebuilding this system, recover:

- `hardware-configuration.nix` and `rescue-boot.nix`, which the original file
  imports and which are missing from this repository.
- Its disk layout, boot failure details, installed generations, NixOS package
  sources, and local configuration changes.

Place recovered imports beside `configuration.nix`, after reviewing them.
The preserved `/dev/sda1` entry for `/nix` is historical information, not a
verified description of the current disks. The system's `stateVersion =
"21.05"` is a compatibility setting, not a recovered package version.

The laptop's 2024 inputs are not assumed to be lump's previous inputs. Boot
repair and Linux package compatibility need validation on the recovered system.
