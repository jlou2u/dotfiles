# Reuse the retained channel sources on this laptop to preserve output paths.
# Other machines fetch the same content, checked against its recorded hash.
{ preferLocal ? true }:

let
  pins = builtins.fromJSON (builtins.readFile ./sources.json);
in
builtins.mapAttrs (_: pin:
  if preferLocal && builtins.pathExists pin.storePath then
    builtins.storePath pin.storePath
  else
    builtins.fetchTarball { inherit (pin) url sha256; }
) pins
