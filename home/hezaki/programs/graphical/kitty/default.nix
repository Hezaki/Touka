{
  programs.kitty = {
    enable = true;
    settings = {
      # cursor_trail = 1;
      confirm_os_window_close = 0;
      resize_in_steps = "yes";
    };

    keybindings = {
      "ctrl+backslash" = "show_scrollback";
    };
  };
}
