{
  inputs,
  pkgs,
  config,
  ...
}: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    extraPackages = with pkgs; [
      python3
      coreutils
      mpvpaper
      mpv
      socat
    ];

    settings = {
      plugins = {
        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins-official}";
            enabled = true;
          }
          {
            name = "community";
            kind = "path";
            location = "${inputs.noctalia-plugins-community}";
            enabled = true;
          }
        ];

        enabled = [
          "noctalia/screen_recorder"
          "noctalia/mpvpaper"
          "noctalia/wallhaven"
          "noctalia/translator"
          "noctalia/lyrics"
          "noctalia/bitwarden"
          "noctalia/world_clock"
          "noctalia/timer"
          "noctalia/bongocat"
          "teagar/niri-workspace-preview"
          "raycursive/niri-displays"
          "setyvii/niri-rules-studio"
          "kenn/keybind-cheatsheet"
          "dmopp/nixos-updates"
          "yuuto/calculator"
          "thepunkoff/pomodoro"
          "alexander/screen-toolkit"
          "ashur-d/wallpaper-widget"
          "liamwh/emoji-picker"
          "alok-debnath/shelf"
        ];
      };
      plugin_settings."noctalia/mpvpaper" = {
        video_directory = "/etc/Nixos/assets/wallpapers";
        mute = true;
        hardware_decode = true;
        auto_pause = "full";
      };

      wallpaper = {
        enabled = true;
        directory = "/etc/Nixos/assets/wallpapers";
        fill_mode = "crop";
        fill_color = config.lib.stylix.colors.withHashtag.base0D;
        transition = ["fade" "wipe" "disc" "zoom"];
      };

      backdrop = {
        enabled = true;
        blur_intensity = 0.5;
        tint_intensity = 0.3;
      };

      bar.default = {
        enabled = true;
        position = "top";
        layer = "top";
        reserve_space = true;

        margin_edge = 6;
        margin_ends = 100;
        padding = 14;
        widget_spacing = 6;

        auto_hide = false;
        smart_auto_hide = false;
        show_on_workspace_switch = true;

        concave_edge_corners = true;
        radius_bottom_left = 12;
        radius_bottom_right = 12;

        capsule = true;
        capsule_fill = "surface_container";
        capsule_opacity = 0.9;
        capsule_padding = 6;
        hover_highlight = true;

        start = ["launcher" "wallpaper" "mpvpaper" "workspaces" "media"];
        center = ["clock"];
        end = [
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "battery"
          "control-center"
          "session"
        ];

        dead_zone.actions = {
          left = "panel-toggle launcher";
        };
      };
      dock = {
        enabled = true;
        position = "bottom";
        show_running = true;
        auto_hide = false;
        smart_auto_hide = false;
        reserve_space = true;
        layer = "top";
        margin_edge = 0;
        margin_ends = 0;
        concave_edge_corners = true;
        radius_top_left = 16;
        radius_top_right = 16;
        radius_bottom_left = 16;
        radius_bottom_right = 16;
      };
    };
  };
}
