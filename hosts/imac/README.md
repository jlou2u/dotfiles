# iMac

Awaiting physical access and inspection. The current GitHub `main` branch
already contains `nixosConfigurations.imac7` in `../../flake.nix`, with system
configuration in `../../nixos/` and users in `../../home-manager/`. Its hardware
module declares `x86_64-linux`. These existing files and their lock file are
preserved; their use on the physical iMac has not been verified.

Do not apply the laptop's macOS configuration here. When the machine is
available, confirm its OS and capture the installed generations, package
sources, configuration links, and local overrides. Then compare them with the
existing `imac7` target before reorganizing or activating anything. If the
machine actually runs macOS, add a separate Darwin target using the verified
inventory rather than assuming that the Linux configuration applies.
