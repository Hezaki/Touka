{ pkgs, ... }:

{
  programs.fish = {
    enable = true;
    loginShellInit = ''
      [ "$(tty)" = "/dev/tty1" ] && exec niri-session -l
    '';

    plugins =
      let
        p = pkgs.fishPlugins;
      in
      [
        {
          name = "done";
          src = p.done.src;
        }

        {
          name = "fifc";
          src = p.fifc.src;
        }

        {
          name = "autopair";
          src = p.autopair.src;
        }
      ];

    shellAbbrs = {
      "l" = "lsd -l";
      "ls" = "lsd";
      "l1" = "lsd -1";
      "la" = "lsd -la";
      "ll" = "lsd -ll";
      "lla" = "lsd -lA";
      "llt" = "lsd -l --tree";
      "lt" = "lsd --tree";

      "cd" = "z";
      "cdi" = "zi";
      "cat" = "bat";
      "tree" = "lsd --tree";
      "df" = "duf";

      "vimdiff" = "nvim -d";

      "rm" = "gomi";
      "md" = "mkdir -v";
      "mv" = "mv -v";
      "cp" = "cp -v";
      "gpp" = "g++";
      "tsh" = "trans -shell";

      ".." = "cd ..";
      "..." = "cd ../../";
      "...." = "cd ../../../";

      ":q" = "exit";
      ":wq" = "exit";

      "mpv" = "mpv --loop";
      "fb" = "fastboot";
      "si" = "swayimg";
      "neofetch" = "fastfetch";
      "viobs" = "vi +'Obsidian quick_switch'";
    };

    interactiveShellInit = ''
      set fish_greeting
      fish_vi_key_bindings
      set -U fifc_custom_fzf_opts --layout=reverse --height=50%

      bind --mode insert \t _fifc
      bind --mode default \t _fifc
    '';
  };
}
