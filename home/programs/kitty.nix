_: {
  programs.kitty = {
    enable = true;

    settings = {
      window_padding_width = 16;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      scrollback_lines = 20000;

      hide_window_decorations = "yes";
      wayland_titlebar_color = "background";

      tab_bar_edge = "top";
      tab_bar_style = "fade";
      tab_fade = "0.25 0.5 0.75 1";
      tab_bar_min_tabs = 2;
      active_tab_font_style = "bold";
      inactive_tab_font_style = "normal";

      cursor_shape = "beam";
      cursor_beam_thickness = "1.5";
      cursor_blink_interval = 0;
      mouse_hide_wait = "2.0";
      detect_urls = true;
      url_style = "dotted";

      repaint_delay = 6;
      input_delay = 2;
      sync_to_monitor = true;
    };

    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
      "ctrl+shift+right" = "next_tab";
      "ctrl+shift+left" = "previous_tab";
    };
  };
}
