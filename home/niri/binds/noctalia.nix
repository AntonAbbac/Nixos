{
  wayland.windowManager.niri.settings.binds = {
    "Mod+D" = {
      _props.hotkey-overlay-title = "Launcher";
      spawn-sh = "noctalia msg panel-toggle launcher";
    };
    "Mod+S".spawn-sh = "noctalia msg panel-toggle control-center";
    "Mod+Shift+Comma".spawn-sh = "noctalia msg settings-toggle";

    "Mod+F1" = {
      _props.hotkey-overlay-title = "Keybind Cheatsheet";
      spawn = ["noctalia" "msg" "panel-toggle" "kenn/keybind-cheatsheet:cheatsheet"];
    };
    "Mod+P" = {
      _props.hotkey-overlay-title = "Toggle Pomodoro";
      spawn = ["noctalia" "msg" "plugin" "thepunkoff/pomodoro:pomodoro" "all" "toggle"];
    };
    "Mod+Shift+Period" = {
      _props.hotkey-overlay-title = "Emoji Picker";
      spawn = ["noctalia" "msg" "panel-toggle" "liamwh/emoji-picker:desktop"];
    };
    "Mod+Shift+D" = {
      _props.hotkey-overlay-title = "Toggle Shelf";
      spawn = ["noctalia" "msg" "plugin" "alok-debnath/shelf:service" "all" "toggle"];
    };
    "Mod+Shift+R" = {
      _props.hotkey-overlay-title = "Toggle Screen Recorder";
      spawn = ["noctalia" "msg" "plugin" "noctalia/screen_recorder:service" "all" "toggle"];
    };

    "XF86AudioRaiseVolume" = {
      _props.allow-when-locked = true;
      spawn-sh = "noctalia msg volume-up";
    };
    "XF86AudioLowerVolume" = {
      _props.allow-when-locked = true;
      spawn-sh = "noctalia msg volume-down";
    };
    "XF86AudioMute" = {
      _props.allow-when-locked = true;
      spawn-sh = "noctalia msg volume-mute";
    };

    "XF86MonBrightnessUp" = {
      _props.allow-when-locked = true;
      spawn-sh = "noctalia msg brightness-up";
    };
    "XF86MonBrightnessDown" = {
      _props.allow-when-locked = true;
      spawn-sh = "noctalia msg brightness-down";
    };
  };
}
