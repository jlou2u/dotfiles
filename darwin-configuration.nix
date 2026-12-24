# Compatibility entry point for ~/.nixpkgs/darwin-configuration.nix.
{ ... }:

{
  imports = [ ./hosts/laptop/darwin.nix ];
}
