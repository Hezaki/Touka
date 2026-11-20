{ config, ... }:
let
  font = config.stylix.fonts.monospace.name;
in
with config.lib.stylix.colors;
{
  xdg.configFile = {
    "tridactyl/tridactylrc" = {
      force = true;
      text = # vim
        ''
          set smoothscroll true
          guiset hoverlink none
          set keyboardlayoutforce true
          set hintstyles.bg none
          set hintstyles.outline none
          set hinthideobscured true
          set profiledir /home/hezaki/.config/zen/hqzk/
          set tabsort mru

          bind <space>ff fillcmdline open
          bind <space>b fillcmdline taball
          bind b fillcmdline bmarks -t
        '';
    };

    "tridactyl/themes/main.css" = {
      force = true;
      text = # css
        ''
          :root {
            --tridactyl-font-family: "${font}";
            --tridactyl-font-size: 25px; 
            --tridactyl-small-font-size: 12px;

            --tridactyl-fg: #${base04};
            --tridactyl-bg: #${base00};
            --tridactyl-hint-active-fg: #${base05};
            --tridactyl-hint-active-bg: #${base00};
            --tridactyl-cmdl-fg: #${base04};
            --tridactyl-cmdl-bg: #${base00};
            --tridactyl-url-fg: #${base05};
            --tridactyl-status-border: 1.5px solid #${base01};
            --tridactyl-status-border-radius: 16px;
          }

          .TridactylStatusIndicator {
            position: fixed !important;
            left: 10px !important;
            right: auto !important;
            bottom: 10px !important;
          }

          :root .sectionHeader {
            background: var(--tridactyl-cmplt-bg) !important;
            background-image: none !important;
          }

          span.TridactylHint {
            background: #${base02} !important;
            color: #${base04} !important;
            border: 1px solid #${base03} !important;
            border-radius: 16px !important;
          }
        '';
    };
  };
}
