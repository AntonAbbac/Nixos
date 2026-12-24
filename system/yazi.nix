{pkgs, ...}: {
  programs.nix-ld.enable = true;

  programs.yazi = {
    enable = true;
    package = pkgs.yazi.override {_7zz = pkgs._7zz-rar;};
    settings = {
      yazi = {
        mgr = {
          show_hidden = true;
          sort_dir_first = true;
        };
        opener = {
          edit = [
            {
              run = ''micro "$@"'';
              block = true;
              for = "unix";
            }
          ];
        };
      };
    };
  };

  services.gvfs.enable = true;
  services.tumbler.enable = true;
  services.udisks2.enable = true;

  environment.systemPackages = with pkgs; [
    ffmpegthumbnailer
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    ntfs3g
    p7zip
    unrar
    unzip
  ];
}
