{ pkgs, lib, ... }:

{
  config = lib.mkIf pkgs.stdenv.isLinux {
    # Preserved from the previous shared configuration; review when recovering lump.
    systemd.user.services.ollama = {
      enable = false;
      openBlasSupport = false;
      cudaSupport = false;
    };
  };
}
