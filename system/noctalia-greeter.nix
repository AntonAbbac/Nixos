{config, ...}: {
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = ["anton"];
    settings = {
      session.default = "Niri";
      user.default = "anton";

      appearance = {
        scheme = "Synced";
        theme_mode = config.stylix.polarity or "dark";
        font_family = config.stylix.fonts.sansSerif.name;

        hide_logo = true;
        power_buttons_position = "bottom-right";
        scheme_selector_position = "top-right";

        palette = with config.lib.stylix.colors.withHashtag; {
          primary = base0D;
          on_primary = base00;
          secondary = base0E;
          on_secondary = base00;
          tertiary = base0C;
          on_tertiary = base00;
          error = base08;
          on_error = base00;
          surface = base00;
          on_surface = base05;
          surface_variant = base01;
          on_surface_variant = base04;
          outline = base03;
          shadow = base00;
          hover = base02;
          on_hover = base06;
        };

        wallpaper = {
          path = "${config.stylix.image}";
          fill_mode = "crop";
          fill_color = config.lib.stylix.colors.withHashtag.base00;
          blur = 0.4;
          tint = 0.2;
        };
      };

      cursor = {
        theme = config.stylix.cursor.name;
        size = config.stylix.cursor.size;
        path = config.stylix.cursor.package;
      };

      clock = {
        enabled = true;
        position = "above-panel";
        time_format = "{:%H:%M}";
        date_format = "%A, %x";
      };
    };
  };
}
