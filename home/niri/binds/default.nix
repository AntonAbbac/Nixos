{lib, ...}: {
  imports = lib.pipe (builtins.readDir ./.) [
    (lib.filterAttrs (n: t: t == "regular" && lib.hasSuffix ".nix" n && n != "default.nix"))
    builtins.attrNames
    (map (n: ./. + "/${n}"))
  ];
}
