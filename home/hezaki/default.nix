{
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./programs
    ./stylix
  ];

  home = {
    username = "hezaki";
    homeDirectory = "/home/hezaki";
    stateVersion = "26.11";

    packages = with pkgs; [
      # parsec-bin
      # tuba
      inputs.jes.packages.${pkgs.stdenv.hostPlatform.system}.default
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
      gcr_4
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
      # libreoffice
      losslesscut-bin
      lua
      lua-language-server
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
      openfreebuds
      piper
      pkg-config
      ppsspp-sdl-wayland
      prettierd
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
    overlays = [
      inputs.firefox-addons.overlays.default
      inputs.ts3.overlays.default
    ];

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
