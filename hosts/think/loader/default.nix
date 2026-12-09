{
  lib,
  pkgs,
  inputs,
  ...
}:

{
  imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

  boot = {
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      autoGenerateKeys.enable = true;

      autoEnrollKeys = {
        enable = true;
        includeMicrosoftKeys = true;
        autoReboot = true;
      };
    };

    loader = {
      systemd-boot.enable = lib.mkForce false;
      efi.canTouchEfiVariables = true;
      timeout = null;
    };

    initrd = {
      compressor = "zstd";
      compressorArgs = [ "-9" ];
      availableKernelModules = [
        "nvme"
        "xhci_pci_renesas"
        "usbhid"
        "rtsx_pci_sdmmc"
        "ehci_pci"
      ];
    };

    kernelPackages = pkgs.linuxPackages_xanmod_latest;

    kernelParams = [
      "quiet"
      "amdgpu.seamless=1"
      "page_alloc.shuffle=1"
      "boot.shell_on_fail"
      "psmouse.synaptics_intertouch=0"
    ];

    kernelModules = [
      "amdgpu"
      "ntsync"
    ];

    kernel.sysctl = {
      "vm.swappiness" = 60;
    };

    tmp.cleanOnBoot = true;
    consoleLogLevel = 0;
  };
}
