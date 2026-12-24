{pkgs, ...}: {
  stylix = {
    enable = true;
    polarity = "dark";
    image = ../../assets/wallpapers/lawliet.png;

    base16Scheme = {
      base00 = "0d1b2a";
      base01 = "132436";
      base02 = "1b3148";
      base03 = "4c6680";
      base04 = "7e97b0";
      base05 = "d9e2ec";
      base06 = "e6eef5";
      base07 = "f2f7fa";

      base08 = "e88a8a";
      base09 = "e5a97c";
      base0A = "e0c98a";
      base0B = "7fd8a8";
      base0C = "58bbcb";
      base0D = "66d9d7";
      base0E = "9aa8e8";
      base0F = "97e0df";
    };

    opacity = {
      terminal = 0.90;
      popups = 0.92;
      applications = 1.0;
    };

    fonts = {
      serif = {
        package = pkgs.ibm-plex;
        name = "IBM Plex Serif";
      };

      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };

      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };

      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      sizes = {
        applications = 10;
        terminal = 11;
        desktop = 10;
        popups = 10;
      };
    };

    cursor = {
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-dark";
      size = 24;
    };
  };
}
