{pkgs, ...}: {
  programs.micro = {
    enable = true;
    settings = {
      autosave = 0;
      autosu = true;
      clipboard = "external";
      eofnewline = true;
      hlsearch = true;
      incsearch = true;
      keepautoindent = true;
      mkparents = true;
      mouse = true;
      relativeruler = false;
      rmtrailingws = true;
      ruler = true;
      savecursor = true;
      saveundo = true;
      scrollbar = false;
      softwrap = true;
      tabsize = 2;
      tabstospaces = true;
      useprimary = false;
    };
  };

  home.packages = with pkgs; [
    wl-clipboard
  ];

  home.sessionVariables = {
    EDITOR = "micro";
    VISUAL = "micro";
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/plain" = "micro.desktop";
      "text/x-shellscript" = "micro.desktop";
      "application/json" = "micro.desktop";
      "application/x-yaml" = "micro.desktop";
      "text/markdown" = "micro.desktop";
      "text/x-nix" = "micro.desktop";
    };
  };
}
