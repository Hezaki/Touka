{
  imports = [
    ./bat
    ./btop
    ./editors
    ./fastfetch
    ./fd
    ./fzf
    ./git
    ./jujutsu
    ./lsd
    ./opencode
    ./pandoc
    ./ripgrep
    ./shell
    ./tmux
    ./yazi
  ];

  programs = {
    broot.enable = true;
    yt-dlp.enable = true;
    zoxide.enable = true;
  };
}
