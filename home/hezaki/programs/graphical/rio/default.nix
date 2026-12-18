{
  programs.rio = {
    enable = true;

    settings = {
      confirm-before-quit = false;
      copy-on-select = true;
      use-drawable-chars = true;
      editor.program = "vi";
      effects.trail-cursor = false;
      padding = 0;
      navigation.mode = "Plain";
      navigation.use-split = true;

      fonts = {
        size = 26;
        family = "JetBrainsMono Nerd Font";
      };

      cursor = {
        shape = "beam";
        blinking = false;
      };

      bindings.keys = [
        {
          key = "[";
          "with" = "control";
          action = "ToggleVIMode";
        }
      ];
    };
  };
}
