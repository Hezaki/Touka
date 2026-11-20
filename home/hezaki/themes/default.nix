{
  pkgs,
  inputs,
  config,
  ...
}:

{
  imports = with inputs; [ stylix.homeModules.stylix ];

  stylix = {
    enable = true;
    image = ./images/wp.png;
    polarity = "dark";
    enableReleaseChecks = false;

    base16Scheme = {
      # main colors
      base00 = "#131314";
      base01 = "#201f20";
      base02 = "#2e3035";
      base03 = "#3f4146";
      base04 = "#e5e2e2";
      base05 = "#c6c6cb";
      base06 = "#e5e2e2";
      base07 = "#868688";

      # syntax colors
      base08 = "#ffb3ab";
      base09 = "#f5bc74";
      base0A = "#e2c45c";
      base0B = "#80d6a3";
      base0C = "#4ecde3";
      base0D = "#adc6ff";
      base0E = "#d1bcff";
      base0F = "#ffb2cc";
    };

    cursor = {
      name = "GoogleDot-Custom";
      package = inputs.nix-cursors.packages.${pkgs.stdenv.hostPlatform.system}.google-cursor.override {
        background_color = "#${config.lib.stylix.colors.base05}";
        outline_color = "#${config.lib.stylix.colors.base05}";
        accent_color = "#${config.lib.stylix.colors.base05}";
      };
      size = 17;
    };

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;

      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };

    fonts = {
      serif = {
        name = "JetBrainsMono NerdFont";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };

      monospace = config.stylix.fonts.serif;
      emoji.package = pkgs.noto-fonts-color-emoji;
      sizes.terminal = 19;
    };

    targets = {
      rio.fonts.enable = false;
      tmux.enable = false;
      swaync.enable = false;
      neovim.enable = false;
      neovide.enable = false;

      gtk.extraCss = # css
        ''
          button,
          entry,
          spinbutton,
          dropdown {
            border-radius: 20px;
          }

          popover,
          popover contents,
          menu,
          frame > border {
            border-radius: 20px;
          }

          tooltip {
            border-radius: 12px;
          }

          check,
          radio,
          notebook tab {
            border-radius: 8px;
          }

          scrollbar slider,
          switch,
          progressbar trough,
          progressbar progress {
            border-radius: 999px;
          }
        '';

      qt = {
        enable = true;
        platform = "qtct";
        standardDialogs = "xdgdesktopportal";
      };

      zen-browser.profileNames = [
        "hqzk"
        # "russl"
      ];
    };
  };

  gtk =
    let
      opts = {
        gtk-button-images = 0;
        gtk-decoration-layout = "";
        gtk-enable-primary-paste = false;
        gtk-menu-images = 0;
      };
    in
    {
      enable = true;
      gtk4.extraConfig = opts;
      gtk3.extraConfig = opts;
    };

  qt.enable = true;
}
