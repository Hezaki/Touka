{
  imports = [
    ./bat
    ./btop
    ./fastfetch
    ./fd
    ./fzf
    ./git
    ./jujutsu
    ./lsd
    ./neovim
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
