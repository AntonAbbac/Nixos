{
  wayland.windowManager.niri.settings.binds = {
    "Mod+Shift+Slash".show-hotkey-overlay = {};

    "Mod+Return" = {
      _props.hotkey-overlay-title = "Open a Terminal";
      spawn = ["kitty"];
    };

    "Print".screenshot = {};
    "Ctrl+Print".screenshot-screen = {};
    "Alt+Print".screenshot-window = {};

    "Mod+Shift+E".quit = {};
  };
}
