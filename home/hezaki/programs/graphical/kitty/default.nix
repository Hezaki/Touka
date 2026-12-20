{
  programs.kitty = {
    enable = true;

    keybindings = {
      "ctrl+backslash" = "show_scrollback";
    };

    settings = ''
      cursor_trail 1
    '';
  };
}
