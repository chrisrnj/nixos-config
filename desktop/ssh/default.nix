{ config, ... }:

let
  hostName = config.networking.hostName;
in
{
  services.openssh.ports = [ 6755 ];

  users.users.christiano.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM3jljh4pCiZZFGyyMyezj9OCnjEy44DJTzr924vX+RY christiano@${hostName}" #MacBook macOS
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE1qCoqVmtRc1hgiD1GQ7aN44KIi3O1nrAW6rnWYy59r christiano@${hostName}" #MacBook Linux
  ];

  # Make SSH available on initrd.
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
      authorizedKeys = config.users.users.christiano.openssh.authorizedKeys.keys;
    };
  };
}
