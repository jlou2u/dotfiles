{ pkgs, lib, ... }:

{
  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  # Preserve the original ordering after nix-darwin's own packages.
  environment.systemPackages = lib.mkAfter
    [ pkgs.alacritty
      pkgs.fzf
      pkgs.nix-output-monitor
      pkgs.tmux
      pkgs.tree
      pkgs.vim
      pkgs.wget
    ];

  nix.configureBuildUsers = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.settings.substituters = [ "https://nixcache.reflex-frp.org" ];
  nix.settings.trusted-public-keys = lib.mkBefore [ "ryantrinkle.com-1:JJiAKaRv9mWgpVAz8dwewnZe0AzzEAzPkagE9SP5NWI=" ];

  # Auto upgrade nix package and the daemon service.
  services.nix-daemon.enable = true;

  programs.fish.enable = true;

  system.defaults = {
    dock.autohide = true;
    dock.mru-spaces = false;
    finder.AppleShowAllExtensions = true;
    finder.FXPreferredViewStyle = "clmv";
    loginwindow.LoginwindowText = "Lewis Acquisitions";
  };

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 4;
}
