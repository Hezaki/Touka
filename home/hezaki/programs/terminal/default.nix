{
  imports = [
    ./bat
    ./btop
    ./editors
    ./fd
    ./fzf
    ./git
    ./jujutsu
    ./lsd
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
    fastfetch.enable = true;
  };
}
