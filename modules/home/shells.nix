{ pkgs, lib, ... }:

{
  programs.atuin = {
    enable = true;
  };

  programs.bash = {
    enable = true;
    # Keep custom setup after normal integrations and before direnv (mkAfter).
    initExtra = lib.mkOrder 1100 ''
      . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
    '';
    profileExtra = ''
      [[ $- == *i* ]] && exec fish
    '';
  };

  programs.carapace = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv = { enable = true; };
  };

  programs.dircolors = {
    enable = true;
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = lib.mkOrder 1100 ''
      ${pkgs.any-nix-shell}/bin/any-nix-shell fish --info-right | source
    '';
  };

  programs.fzf = {
    enable = true;
  };

  programs.navi = {
    enable = true;
  };

  programs.nix-index = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
  };
}
