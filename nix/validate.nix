# Force both laptop targets through module and package evaluation, without builds.
let
  targets = import ../default.nix { };
in
{
  home = targets.laptop.home.drvPath;
  darwin = targets.laptop.darwin.drvPath;
}
