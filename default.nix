# Explicit build targets. iMac and lump remain inactive until inspected.
{ sources ? import ./nix/sources.nix { } }:

let
  pkgs = import sources.nixpkgs {
    system = "x86_64-darwin";
    config = import ./config.nix;
    overlays = [ ];
  };
  home = import (sources.home-manager + "/modules") {
    inherit pkgs;
    configuration = ./hosts/laptop/home.nix;
  };
  darwin = import sources.darwin {
    nixpkgs = sources.nixpkgs;
    system = "x86_64-darwin";
    configuration = {
      imports = [ ./hosts/laptop/darwin.nix ];
      nixpkgs.config = import ./config.nix;
      nixpkgs.overlays = [ ];
    };
  };
in
{
  laptop = {
    home = home.activationPackage;
    darwin = darwin.system;
  };
}
