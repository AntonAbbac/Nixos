{...}: {
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "small";
        source = "nixos";
        padding = {
          top = 1;
          right = 3;
        };
      };
      display = {
        separator = " │ ";
        color = {
          keys = "blue";
          separator = "white";
        };
      };
      modules = [
        {
          type = "title";
          format = "{user-name-colored}@{host-name-colored}";
        }
        "break"
        {
          type = "os";
          key = "os  ";
        }
        {
          type = "kernel";
          key = "krnl";
        }
        {
          type = "wm";
          key = "wm  ";
        }
        {
          type = "shell";
          key = "sh  ";
        }
        {
          type = "packages";
          key = "pkgs";
        }
        {
          type = "memory";
          key = "mem ";
          format = "{used} / {total}";
        }
        {
          type = "uptime";
          key = "up  ";
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
          paddingLeft = 0;
        }
      ];
    };
  };
}
