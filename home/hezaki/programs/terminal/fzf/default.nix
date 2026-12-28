{ config, ... }:
with config.lib.stylix.colors;
{
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;

    historyWidget.options = [
      "--sort"
      "--exact"
      "--multi"
      "--color='border:#${base03},separator:#${base03}'"
    ];
  };
}
