theme: {lib, ...}: let
  folders = lib.attrNames (lib.filterAttrs
    (name: type: type == "directory" && name != "themes" && !lib.hasPrefix "_" name)
    (builtins.readDir ./.));

  isModule = path: let
    name = baseNameOf path;
  in
    lib.hasSuffix ".nix" name && !lib.hasPrefix "_" name;

  modules = lib.filter isModule (lib.concatMap
    (folder: lib.filesystem.listFilesRecursive (./. + "/${folder}"))
    folders);
in {
  imports = modules ++ [(./themes + "/${theme}.nix")];

  home.stateVersion = "26.05";
}
