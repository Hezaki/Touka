{ config, ... }:
with config.lib.stylix.colors;
{
  programs.fastfetch = {
    enable = true;

    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

      display = {
        color = "#${base07}";
        separator = " :: ";

        freq = {
          ndigits = 3;
          spaceBeforeUnit = "never";
        };

        size = {
          maxPrefix = "MB";
          ndigits = 0;
          spaceBeforeUnit = "never";
        };
      };

      logo = {
        width = 30;
        source = "~/Downloads/StickerLogo/touka.jpg";
        type = "kitty";

        padding.right = 2;
      };

      modules = [
        {
          type = "title";
          format = "{user-name-colored}{#light_red}@{host-name-colored}";
        }

        {
          type = "os";
          key = "System     ";
        }
        {
          type = "host";
          key = "Host       ";
        }
        {
          type = "kernel";
          key = "Kernel     ";
        }
        {
          type = "uptime";
          key = "Uptime     ";
        }
        {
          type = "packages";
          key = "Packages   ";
        }
        {
          type = "shell";
          key = "Shell      ";
        }
        {
          type = "Editor";
          key = "Editor     ";
        }
        {
          type = "terminal";
          key = "Terminal   ";
        }
        {
          type = "wm";
          key = "Desktop    ";
        }
        {
          type = "cpu";
          key = "CPU        ";
        }
        {
          type = "memory";
          key = "Memory     ";
        }

        {
          type = "colors";
          key = "Colors     ";
          symbol = "circle";
        }
      ];
    };
  };
}
