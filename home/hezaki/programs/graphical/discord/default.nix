{ inputs, ... }:
{
  imports = with inputs; [ nixcord.homeModules.nixcord ];
  nixpkgs.config.allowUnfreePackages = [
    "discord-phoenix"
    # "insert-dylib" # Uncomment on macOS
  ];

  programs.nixcord = {
    enable = true;
    discord.phoenix = {
      enable = true;
      clientMod = "equicord";
    };
  };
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
}
