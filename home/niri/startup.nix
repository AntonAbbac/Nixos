{
  wayland.windowManager.niri.settings._children = [
    {spawn-at-startup = ["syncthing" "--no-browser"];}
    {spawn-at-startup = ["obsidian"];}

    {
      window-rule._children = [
        {geometry-corner-radius = 12;}
        {clip-to-geometry = true;}
      ];
    }

    {
      window-rule._children = [
        {match._props.app-id = "dev.noctalia.Noctalia";}
        {open-floating = true;}
        {default-column-width.fixed = 1080;}
        {default-window-height.fixed = 920;}
      ];
    }
  ];
}
