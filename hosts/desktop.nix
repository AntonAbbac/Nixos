{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.initrd.availableKernelModules = ["nvme" "ahci" "xhci_pci" "usb_storage" "sd_mod"];
  boot.initrd.kernelModules = [];
  boot.kernelModules = ["kvm-amd"];
  boot.extraModulePackages = [];

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/3e8932f8-3ce2-492a-b648-0337554ed9d0";
    fsType = "ext4";
    options = ["defaults" "nofail" "exec"];
  };

  environment.systemPackages = with pkgs; [
    r2modman
    steam-run
  ];

  programs.steam.enable = true;

  swapDevices = [];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
