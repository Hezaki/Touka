{ pkgs, inputs, ... }:

{
  imports = [
    ./programs
    ./stylix
  ];

  home = {
    username = "hezaki";
    homeDirectory = "/home/hezaki";
    stateVersion = "26.11";

    packages =
      with pkgs;
      with inputs;
      [
        # parsec-bin
        # tuba
        android-tools
        authenticator
        bleachbit
        bluetui
        bun
        chafa
        chafa
        cpu-x
        dtrx
        dua
        duf
        element-desktop
        emmet-language-server
        evtest
        foliate
        gcc
        gdb
        glibc
        gnome-control-center
        gnome-decoder
        gnumake
        gomi
        gopls
        jq
        kdePackages.kdenlive
        krita
        libnotify
        libreoffice
        losslesscut-bin
        lua
        lua-language-server
        luajitPackages.jsregexp
        luajitPackages.jsregexp
        luarocks
        lunar-client
        lutgen
        microfetch
        mousai
        nautilus
        nix-init
        nixd
        nixfmt
        nodejs
        onefetch
        piper
        pkg-config
        polkit_gnome
        ppsspp-sdl-wayland
        prettierd
        pywalfox-native
        ripdrag
        scrcpy
        sops
        stylua
        swaybg
        swayimg
        teamspeak3
        tesseract
        unrar
        unzip
        varia
        via
        vscode-langservers-extracted
        wiremix
        xdg-utils
        xenia-canary
        xwayland-satellite
        zenity
      ];
  };

  services.gnome-keyring.enable = true;

  programs = {
    home-manager.enable = true;
    mangohud.enable = true;
  };

  nixpkgs = {
    config = {
      allowUnfree = true;

      permittedInsecurePackages = [
        "electron-28.3.1"
        "mbedtls-2.28.10"
      ];
    };
  };

  nix = {
    package = pkgs.nix;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

    settings = {
      builders-use-substitutes = true;

      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
}
