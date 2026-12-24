{lib, ...}: let
  isModule = path: let
    relative = lib.removePrefix (toString ./.) (toString path);
  in
    lib.hasSuffix ".nix" relative
    && relative != "/default.nix"
    && !lib.hasInfix "/_" relative;
in {
  imports =
    lib.filter isModule (lib.filesystem.listFilesRecursive ./.);
}
