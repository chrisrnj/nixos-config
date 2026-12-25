{ lib, pkgs, ... }:

{
  imports = [
    ./asahi
    ./hardware-configuration.nix # Include the results of the hardware scan.
    ./programs
    ./ssh
  ];

  # Workaround for background brightness not changing until system suspend and wake (AsahiLinux/linux#499).
  systemd.user.services.backlight-kick = {
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig.Type = "oneshot";
    script =
      let
        kscreen-doctor = lib.getExe' pkgs.kdePackages.libkscreen "kscreen-doctor";
      in
      ''
        sleep 1
        ${kscreen-doctor} --dpms off
        sleep 1
        ${kscreen-doctor} --dpms on
      '';
  };

  # Workaround required for hardware accelerated video on Asahi.
  environment.sessionVariables = {
    MOZ_USE_XINPUT2 = "1";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };

  nixpkgs.hostPlatform = "aarch64-linux";

  fileSystems = {
    "/".options = [ "compress=zstd" "noatime" ];
    "/home".options = [ "compress=zstd" "noatime" ];
    "/nix".options = [ "compress=zstd" "noatime" ];
  };

  services.xserver.xkb = {
    layout = "us";
    model = "apple";
    variant = "alt-intl";
  };

  console.keyMap = "us";

  system.stateVersion = "26.11";
}
