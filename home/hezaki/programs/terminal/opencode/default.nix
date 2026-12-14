{
  programs.opencode = {
    enable = true;

    cli = {
      plugins = [
        {
          package = "@leohenon/opencode-vim-plugin";
          options.enabled = true;
        }
      ];

      theme = {
        name = "stylix";
        mode = "system";
      };

      session = {
        sidebar = "hide";
        tps = false;
      };

      tabs = {
        indicators = "numbers";
        layout = "horizontal";
        scope = "cwd";
        mode = "off";
      };

      terminal.title = true;
      animations = true;
    };
  };
}
