{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extest.enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
    extraPackages = with pkgs; [ gamescope ];
    protontricks.enable = true;

    package = pkgs.steam.override {
      extraEnv = {
        PROTON_USE_NTSYNC = 1;
        PROTON_LOCAL_SHADER_CACHE = 1;
      };
    };
  };
}
