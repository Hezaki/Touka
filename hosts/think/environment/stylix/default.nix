{ inputs, ... }:

{
  imports = with inputs; [ stylix.nixosModules.stylix ];

  stylix = {
    enable = true;
    image = ../../../../home/hezaki/stylix/wp.png;
    polarity = "dark";

    base16Scheme = {
      base00 = "#131313";
      base01 = "#1F1F1F";
      base02 = "#2a2a2a";
      base03 = "#393939";
      base04 = "#e2e2e2";
      base05 = "#c6c6c6";
      base06 = "#e2e2e2";
      base07 = "#868688";

      base08 = "#ffb3ab";
      base09 = "#f5bc74";
      base0A = "#e2c45c";
      base0B = "#80d6a3";
      base0C = "#4ecde3";
      base0D = "#adc6ff";
      base0E = "#d1bcff";
      base0F = "#ffb2cc";
    };

    targets = {
      console.colors.enable = false;
      plymouth.enable = false;
    };
  };
}
