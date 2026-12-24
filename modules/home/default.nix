{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./shells.nix
    ./editors.nix
    ./neovim.nix
    ./terminal.nix
    ./git.nix
    ./tmux.nix
    ./linux.nix
  ];

  home.username = "justin";
  home.homeDirectory = if pkgs.stdenv.isDarwin then "/Users/justin" else "/home/justin";
  programs.home-manager.enable = true;

  # Compatibility baseline, not the package version. Keep when updating inputs.
  home.stateVersion = "23.11";
}
