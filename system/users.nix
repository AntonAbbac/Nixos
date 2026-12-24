{pkgs, ...}: {
  programs.zsh.enable = true;

  users.users = {
    anton = {
      isNormalUser = true;
      hashedPasswordFile = "/etc/secrets/password";
      extraGroups = [
        "wheel"
        "disk"
        "audio"
        "video"
        "input"
        "storage"
        "networkmanager"
        "systemd-journal"
      ];
      shell = pkgs.zsh;
      packages = with pkgs; [
        tree
      ];
    };

    miraven = {
      isNormalUser = true;
      hashedPasswordFile = "/etc/secrets/password";
      extraGroups = [
        "audio"
        "gamemode"
        "input"
        "networkmanager"
        "video"
        "wheel"
      ];
      shell = pkgs.zsh;
      packages = with pkgs; [
        tree
      ];
    };
  };

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };
}
