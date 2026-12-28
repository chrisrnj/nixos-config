{ pkgs, ... }:

let
  inherit (pkgs.stdenv.hostPlatform) isx86_64;

  proton-cachyos =
    if isx86_64 then pkgs.proton-cachyos-bin_x86_64_v3
    else pkgs.proton-cachyos-bin;

  proton-ge =
    if isx86_64 then pkgs.proton-ge-bin_edge
    else pkgs.proton-ge-bin;
in
{
  programs.steam = {
    enable = isx86_64;

    package = pkgs.steam.override {
      extraEnv = {
        PROTON_ENABLE_WAYLAND = "1";
        PROTON_USE_PIPEWIRE = "1";
        PROTON_FSR4_UPGRADE = "1";
        PROTON_DISCORD_BRIDGE = "1";
        PROTON_DXVK_LOWLATENCY = "1";
        PROTON_VKD3D_LOWLATENCY = "1";
        MANGOHUD = "1";
      };
    };

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    extraCompatPackages = [
      proton-cachyos
      proton-ge
    ];
  };
}
