{ config, ... }:
with config.lib.stylix.colors;
{
  programs.kitty = {
    enable = true;
    enableGitIntegration = true;
    shellIntegration.enableFishIntegration = true;

    settings = {
      cursor_trail = 0;
      confirm_os_window_close = 0;
      resize_in_steps = true;
      tab_title_max_length = 24;
      enabled_layouts = "vertical";
      tab_bar_style = "fade";
      allow_remote_control = "yes";
    };

    keybindings = {
      "ctrl+[" = "show_scrollback";
      "ctrl+shift+p" = "kitten choose";

      "alt+1" = "goto_tab 1";
      "alt+2" = "goto_tab 2";
      "alt+3" = "goto_tab 3";
      "alt+4" = "goto_tab 4";
      "alt+5" = "goto_tab 5";
      "alt+6" = "goto_tab 6";
      "alt+7" = "goto_tab 7";
      "alt+8" = "goto_tab 8";
      "alt+9" = "goto_tab 9";
      "alt+0" = "goto_tab 10";

      "alt+enter" = "new_tab";
      "alt+h" = "neighboring_window left";
      "alt+j" = "neighboring_window down";
      "alt+k" = "neighboring_window up";
      "alt+l" = "neighboring_window right";
    };
  };
}
