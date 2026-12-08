{ pkgs, lib, ... }:
{
  systemd.targets.network-online.wantedBy = pkgs.lib.mkForce [ ];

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
}
