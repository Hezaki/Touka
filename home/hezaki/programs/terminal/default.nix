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
    ./pandoc
    ./pi
    ./ripgrep
    ./shell
    ./yazi
    ./zk
  ];

  programs = {
    broot.enable = true;
    yt-dlp.enable = true;
    zoxide.enable = true;
  };
}
