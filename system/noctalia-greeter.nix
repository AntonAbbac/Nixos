_: {
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = ["anton"];
    settings = {
      session.default = "Niri";
      user.default = "anton";
      appearance = {
        hide_logo = true;
        power_buttons_position = "bottom-right";
        scheme_selector_position = "top-right";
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
