{
  programs.keepassxc = {
    enable = true;
    autostart = true;

    settings = {
      FdoSecrets.Enabled = true;
      Browser.Enabled = true;

      GUI = {
        MinimizeOnStartup = true;
        ApplicationTheme = "classic";
        CompactMode = true;
        HideGroupPanel = true;
        HideMenubar = true;
        HidePasswords = false;
        HidePreviewPanel = true;
        HideToolbar = true;
      };
    };
  };
}
