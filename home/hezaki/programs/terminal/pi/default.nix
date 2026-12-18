{
  programs.pi-coding-agent = {
    enable = true;

    settings = {
      defaultProvider = "openai";
      packages = [
        "npm:pi-vim"
        "npm:pi-zentui"
      ];
    };
  };

  home.file.".pi/agent/zentui.json".text = # js
    ''
      {
        "components": {
          "editor": {
            "enabled": true,
            "style": "minimalist"
          },
          "footer": {
            "style": "hidden"
          },
          "userMessages": {
            "enabled": false,
            "style": "compact"
          }
        }
      }

    '';
}
