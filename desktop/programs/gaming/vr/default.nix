{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wayvr
    bs-manager
  ];

  # WiVRn
  services.wivrn = {
    enable = true;
    autoStart = true;
    openFirewall = true;
    highPriority = true;
    steam = {
      enable = config.programs.steam.enable;
      importOXRRuntimes = true;
    };
  };
}
