_: {
  programs.git = {
    enable = true;
    config = {
      safe.directory = "/etc/Nixos";
      credential.helper = "store";
      init.defaultBranch = "main";
    };
  };
}
