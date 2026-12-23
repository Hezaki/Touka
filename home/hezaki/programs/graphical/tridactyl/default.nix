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

          unbind d
          bind <space>ff fillcmdline open
          bind <space>b fillcmdline taball
          bind b fillcmdline bmarks -t

          "https://github.com/tridactyl/tridactyl/blob/5e62abfa5e450462e87b20af72ad4935fbf1fd91/.tridactylrc#L114
          bind / fillcmdline find -r
          bind ? fillcmdline find -r --reverse
          bind n findnext --search-from-view
          bind <C-g> findnext --search-from-view
          bind N findnext --search-from-view --reverse
          bind <C-G> findnext --search-from-view --reverse
          bind gN findselect
          bind <Space>/ nohlsearch

          "youtube
          "bindurl ^https://www\.youtube\.com/ <space>l js document.querySelector('video').currentTime += 10
          "bindurl ^https://www\.youtube\.com/ <space>h js document.querySelector('video').currentTime -= 10
          bindurl ^https://www\.youtube\.com/ f hint -c a#video-title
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
