# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  boot = {
    # Bootloader settings.
    loader = {
      # Use systemd-boot.
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };

    # Enable "Silent boot"
    plymouth.enable = true;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    # ZSwap
    zswap.enable = true;

    # SysRq
    kernel.sysctl."kernel.sysrq" = 1;
  };

  services.btrfs.autoScrub = {
    enable = true;
    fileSystems = [ "/" ];
    interval = "monthly";
  };

  # Disable emergency mode.
  systemd.enableEmergencyMode = false;

  # Essential system tools, always have them available independent of configuration.
  environment.systemPackages = with pkgs; [
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.skanpage
    kdePackages.filelight
    lm_sensors
    libva-utils
    vdpauinfo
    vulkan-tools
    clinfo
    libimobiledevice
    pciutils
    usbutils
    gdb
  ];

  # Periodic garbage collection and cleaning old generations
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 3d";
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Optimize /nix/store on every rebuild
  nix.settings.auto-optimise-store = true;

  # Enable the Flakes feature and the accompanying new nix command-line tool
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
