_: {
  boot = {
    plymouth.enable = true;

    loader = {
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = false;

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        efiInstallAsRemovable = true;
        configurationLimit = 2;
      };
    };
  };
}
