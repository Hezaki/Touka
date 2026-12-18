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
    ./pi
    ./pandoc
    ./ripgrep
    ./shell
    ./yazi
  ];

  programs = {
    broot.enable = true;
    yt-dlp.enable = true;
    zoxide.enable = true;
  };
}
