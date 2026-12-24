{ ... }:

{
  imports = [ ../../modules/darwin ];

  security.pam.enableSudoTouchIdAuth = true;

  # This Linux builder belongs to the laptop's existing setup.
  nix.distributedBuilds = true;
  nix.buildMachines = [
    {
      hostName = "obelisk-docker-nix-builder";
      sshUser = "root";
      sshKey = "/Users/justin/.ssh/id_rsa";
      systems = [ "x86_64-linux" "i686-linux" ];
      maxJobs = 2;
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
    }
  ];
  nix.extraOptions = ''
    builders-use-substitutes = true
  '';
}
