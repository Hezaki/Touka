{ pkgs, ... }:

{
  programs.fish = {
    enable = true;
    loginShellInit = ''
      [ "$(tty)" = "/dev/tty1" ] && exec niri-session -l
    '';

    plugins = with pkgs.fishPlugins; [
      {
        name = "done";
        src = done.src;
      }

      {
        name = "fifc";
        src = fifc.src;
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

      "vi" = "nvim --remote-ui --server $HOME/.cache/nvim/server.pipe";
      "vim" = "nvim --remote-ui --server $HOME/.cache/nvim/server.pipe";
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
      "oc" = "opencode mini";
    };

    interactiveShellInit = # bash
      ''
        set fish_greeting
        fish_vi_key_bindings
        set -U fifc_custom_fzf_opts --layout=reverse --height=50%

        # Binds
        bind --mode insert \t _fifc
        bind --mode default \t _fifc

        # Prompt
        function fish_mode_prompt; end

        function fish_prompt
          set -l last_status $status
          set_color blue
          echo (prompt_pwd)
          set_color cyan
          echo -n ' '
          if test $last_status -eq 0
            set_color purple
          else
            set_color red
          end
          echo -n '❯ '
          set_color normal
        end
      '';
  };
}
