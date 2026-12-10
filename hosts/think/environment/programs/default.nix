{
  pkgs,
  inputs,
  ...
}:

{
  imports = with inputs; [
    nix-index-database.nixosModules.nix-index
    ./apparmor
    ./bluevien
    ./clamav
    ./dns-crypt
    ./earlyoom
    ./flatpak
    ./kanata
    ./nh
    ./nirinit
    ./nix-ld
    ./polkit
    ./proxy-suite
    ./scx
    ./sops
    ./steam
  ];

  environment.systemPackages = with pkgs; [
    nix-tree
    comma
    impala
    sbctl
    ddcutil
  ];

  documentation = {
    enable = true;
    man.enable = true;
    doc.enable = false;
    dev.enable = false;
  };

  virtualisation = {
    oci-containers.backend = "podman";
    spiceUSBRedirection.enable = true;
  };

  services = {
    fwupd.enable = true;
    flatpak.enable = true;
    udisks2.enable = true;

    earlyoom = {
      enable = true;
      enableNotifications = true;
    };
  };

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-termfilechooser
    ];

    config = {
      common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
      };
    };
  };

  programs = {
    fish.enable = true;
    dconf.enable = true;
    gamemode.enable = true;
    gpu-screen-recorder.enable = true;

    nix-index-database = {
      enable = true;
      comma.enable = true;
    };

    appimage = {
      enable = true;
      binfmt = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };
}
