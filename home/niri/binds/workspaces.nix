{lib, ...}: let
  count = 5;

  numbered = lib.listToAttrs (lib.concatMap (n: let
    s = toString n;
  in [
    {
      name = "Mod+${s}";
      value.focus-workspace = n;
    }
    {
      name = "Mod+Ctrl+${s}";
      value.move-column-to-workspace = n;
    }
    {
      name = "Mod+Shift+${s}";
      value.move-window-to-workspace = n;
    }
  ]) (lib.range 1 count));
in {
  wayland.windowManager.niri.settings.binds =
    numbered
    // {
      "Mod+WheelScrollDown" = {
        _props.cooldown-ms = 150;
        focus-workspace-down = {};
      };
      "Mod+WheelScrollUp" = {
        _props.cooldown-ms = 150;
        focus-workspace-up = {};
      };

      "Mod+Ctrl+Page_Down".move-column-to-workspace-down = {};
      "Mod+Ctrl+Page_Up".move-column-to-workspace-up = {};
    };
}
