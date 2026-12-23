{
  pkgs,
  lib,
  ...
}: {
  imports =
    [./binds]
    ++ lib.pipe (builtins.readDir ./.) [
      (lib.filterAttrs (n: t: t == "regular" && lib.hasSuffix ".nix" n && n != "default.nix"))
      builtins.attrNames
      (map (n: ./. + "/${n}"))
    ];

  wayland.windowManager.niri.enable = true;

  home.packages = with pkgs; [
    kitty
    xwayland-satellite
  ];
}
