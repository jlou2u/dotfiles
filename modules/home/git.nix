{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    package = pkgs.gitAndTools.gitFull;
    userName = "Justin Lewis";
    userEmail = "justin.lewis@gmail.com";
    difftastic.enable = true;
    extraConfig = {
      diff.tool = "vimdiff";
      difftool.prompt = "false";
      log.date = "relative";
      format.pretty = "format:%C(auto,yellow)%h%C(auto,red)% G? %C(auto,cyan)%>(12,trunc)%ad %C(auto,bold blue)%<(7,trunc)%aN%C(auto,bold yellow)%gD%D %C(auto,reset)%s";
      core.fileMode = "false";
    };
  };
}
