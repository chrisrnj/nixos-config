{ ... }:

{
  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    authorizedKeysInHomedir = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  programs.ssh = {
    startAgent = true;
    enableAskPassword = true;
    hosts = {
      "github.com" = {
        order = 100;
        IdentityFile = "/home/christiano/.ssh/github";
        IdentitiesOnly = true;
      };
    };
  };

  environment.variables.SSH_ASKPASS_REQUIRE = "prefer";
}
