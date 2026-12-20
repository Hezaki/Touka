{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extest.enable = true;
    protontricks.enable = true;
    extraPackages = with pkgs; [ gamescope ];

    package = pkgs.steamWithMillennium.override {
      extraEnv = {
        PROTON_USE_NTSYNC = 1;
        PROTON_LOCAL_SHADER_CACHE = 1;
      };
    };

    extraCompatPackages = with pkgs; [
      proton-ge-bin
      proton-cachyos-bin_edge
    ];
  };
}
