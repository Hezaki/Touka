{
  inputs,
  config,
  pkgs,
  ...
}:
with pkgs;
let
  tilish = tmuxPlugins.mkTmuxPlugin {
    pluginName = "tilish";
    version = "fake";
    src = inputs.tmux-tilish;
  };
in
{
  programs.tmux = {
    enable = true;
    plugins = [ { plugin = tilish; } ];
    prefix = "C-a";
    clock24 = true;
    escapeTime = 0;
    baseIndex = 1;
    historyLimit = 5000;
    keyMode = "vi";
    disableConfirmationPrompt = true;
    customPaneNavigationAndResize = true;
    focusEvents = true;

    extraConfig = with config.lib.stylix.colors; ''
      bind r set -g status

      bind-key -T copy-mode-vi "v" send -X begin-selection
      bind-key -T copy-mode-vi "y" send -X copy-selection

      setw -g pane-base-index 2
      set -g status off
      set -g status-justify absolute-centre
      set -g status-position bottom
      set -g status-style "default"
      set -g status-right-length 50
      set -g status-left-length 20
      set -sa terminal-overrides "*:Tc"
      set -gq allow-passthrough on
      set -g window-size latest
      set -g aggressive-resize on
      set -g allow-passthrough on
      set -ga update-environment TERM
      set -ga update-environment TERM_PROGRAM

      set -g default-terminal "tmux-256color"
      set-option -sa terminal-features ',xterm-kitty:RGB'
      set-option -ga terminal-features ",xterm-kitty:usstyle"

      set -g popup-border-lines "rounded"

      set-window-option -g window-status-current-format " #I:#W "
      set-window-option -g window-status-format " #I:#W "

      set -g copy-mode-selection-style "fg=#${base04},bg=#${base02}"
      set-window-option -g window-status-current-style fg=#${base04}
      set-window-option -g window-status-style fg=#${base03}
      set -g window-active-style fg=#${base04}
      set -g popup-style "fg=#${base0B}"
      set -g popup-border-style "fg=#${base02}"
      set -g pane-border-style "fg=#${base02}"
      set -g pane-active-border-style "fg=#${base03}"
      set -g status-style bg=#${base00}

    '';
  };
}
