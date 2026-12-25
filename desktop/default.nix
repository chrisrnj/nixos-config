{ lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix # Include the results of the hardware scan.
    ./networking
    ./programs
    ./ssh
#     ./virtualisation
    ../optional/amdgpu
    ../optional/secureboot
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Update rtl8761bu bluetooth dongle firmware.
  hardware.firmware =
  let
    rtl8761bu-fw = pkgs.stdenvNoCC.mkDerivation {
      pname = "rtl8761bu-firmware";
      version = "0xddd5c761";
      src = pkgs.fetchFromGitHub {
        owner = "yurinogueira";
        repo = "rtl8761bu-firmware";
        rev = "d79e9b1b7075241e53243f14d98acd26823752b0";
        hash = "sha256-06YKNFn7gpbUD5l87pFfUrZnJ8TyEGQfsc/g8tMAbUo=";
      };
      dontBuild = true;
      installPhase = ''
        install -Dm644 rtl8761bu_fw.bin     $out/lib/firmware/rtl_bt/rtl8761bu_fw.bin
        install -Dm644 rtl8761bu_config.bin $out/lib/firmware/rtl_bt/rtl8761bu_config.bin
      '';
    };
  in
    [ (lib.hiPrio rtl8761bu-fw) ];

  fileSystems = {
    "/".options = [ "compress=zstd" "noatime" ];
    "/home".options = [ "compress=zstd" "noatime" ];
    "/nix".options = [ "compress=zstd" "noatime" ];
    "/persist".options = [ "compress=zstd" "noatime" ];
  };

  services.xserver.xkb.layout = "br";

  console.keyMap = "br-abnt2";

  # Enable automatic login for the user.
  services.displayManager.autoLogin = {
    enable = true;
    user = "christiano";
  };

  system.stateVersion = "25.11";
}
