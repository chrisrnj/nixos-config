{ inputs, lib, pkgs, ... }:

{
  imports = [ inputs.nixcord.nixosModules.nixcord ];

  programs.nixcord = {
    enable = true;
    user = "christiano"; # Needed for system-level config
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
    config.plugins.sunbird = {
#       alwaysAnimate.enable = true;
      always-expand-roles.enable = true;
      anonymise-file-names.enable = true;
      bigger-stream-preview.enable = true;
      clear-urls.enable = true;
      disable-call-idle.enable = true;
      double-click-voice-channel.enable = true;
      fakenitro.enable = true;
#       fixImagesQuality.enable = true;
      fix-embeds.enable = true;
      game-activity-toggle.enable = true;
      gif-paste.enable = true;
      message-latency.enable = true;
      message-logger.enable = true;
      no-ads.enable = true;
      no-f1.enable = true;
      no-reply-mention.enable = true;
      no-telemetry.enable = true;
#       onePingPerDm.enable = true;
      platform-indicators = {
        enable = true;
        memberList = false;
        messageHeaders = false;
      };
#       quickMention.enable = true;
      relationship-notifier.enable = true;
      stream-codec-selector.enable = true;
#       voiceMessages.enable = true;
    };
  };
}
