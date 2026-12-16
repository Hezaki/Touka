{ inputs, ... }:
{
  imports = with inputs; [ nixcord.homeModules.nixcord ];
  nixpkgs.config.allowUnfreePackages = [
    "discord-phoenix"
  ];
programs.nixcord.discord.equicord.enable = false;

  programs.nixcord = {
    enable = true;
    discord.phoenix = {
      enable = false;
    };

    # config = {
    #   frameless = true;
    #   autoUpdate = true;
    #   useQuickCss = true;
    #
    #   plugins = {
    #     clearUrls.enable = true;
    #     mutualGroupDms.enable = true;
    #     blockKrisp.enable = true;
    #     callTimer.enable = true;
    #     crashHandler.enable = true;
    #     declutter.enable = true;
    #     fixImagesQuality.enable = true;
    #     fixYoutubeEmbeds.enable = true;
    #     followVoiceUser.enable = true;
    #     quickReply.enable = true;
    #   };
    # };
  };
}
