{
  pkgs,
  ...
}: {
  wayland.windowManager.niri.enable = true;

  home.packages = with pkgs; [
    kitty
    xwayland-satellite
  ];
}
