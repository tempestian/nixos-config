{ vars, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../modules
  ];

  system.stateVersion = vars.stateVersion;

  boot.loader.systemd-boot = {
    enable = true;
    editor = false;
    configurationLimit = 10;
  };

  boot.loader.timeout = 0;
  boot.loader.efi.canTouchEfiVariables = true;

  my.network.ttlFix.enable = true;
  my.network.zapret.enable = true;
  services.stickerbot.enable = true;
  my.cpu.disableBoost = true;
}
