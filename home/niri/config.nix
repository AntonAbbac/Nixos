{config, ...}: let
  keyboard = {
    layout = "br";
  };
in {
  wayland.windowManager.niri.settings = {
    prefer-no-csd = {};
    hotkey-overlay.skip-at-startup = {};
    screenshot-path = "~/Pictures/Screenshots/%Y-%m-%d %H-%M-%S.png";

    debug.honor-xdg-activation-with-invalid-serial = {};

    input = {
      keyboard.xkb = keyboard;
      touchpad.tap = {};
      touchpad.natural-scroll = {};
      focus-follows-mouse = {};
    };

    layer-rule = {
      match = {
        _props.namespace = "^noctalia-backdrop$";
      };
      place-within-backdrop = true;
    };

    layout = {
      background-color = "transparent";
      gaps = 12;
      center-focused-column = "never";

      preset-column-widths._children = [
        {proportion = 0.33333;}
        {proportion = 0.5;}
        {proportion = 0.66667;}
      ];
      default-column-width.proportion = 0.5;

      focus-ring.off = {};
      border = {
        width = 2;
        active-color = config.lib.stylix.colors.withHashtag.base0D;
        inactive-color = config.lib.stylix.colors.withHashtag.base02;
      };
    };
  };
}
