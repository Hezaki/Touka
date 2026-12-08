{
  lib,
  modulesPath,
  inputs,
  pkgs,
  ...
}:
{
  imports = with inputs; [
    chaotic.nixosModules.default
    ./environment
    ./filesystem
    ./hardware
    ./loader
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  services = {
    fwupd.enable = true;
    dbus.implementation = "broker";
    logind.settings.Login = {
      HandleLidSwitchDocked = "ignore";
    };
  };

  systemd.services = {
    disable-micmute-led = {
      wantedBy = [ "multi-user.target" ];
      after = [ "sound.target" ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${pkgs.bash}/bin/bash -c 'echo off > /sys/class/sound/ctl-led/mic/mode'";
      };
    };
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  system.stateVersion = "26.11";
}
