{ pkgs, ... }:

{
  imports = [
    ./steam
  ];

  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos_git;
  };

  # Xbox Controller driver
#   hardware.xpadneo.enable = true;

  # NTSync
  boot.kernelModules = [ "ntsync" ];

  environment.systemPackages = with pkgs; [
    mangohud
    prismlauncher
#     heroic # Waiting for PR #605185 to arrive in nixos-unstable
  ];

  # GPU Screen Recorder
  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };
}
