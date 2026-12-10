{ pkgs, ... }:
{
  systemd.user.services = {
    throne = {
      Unit = {
        Description = "Run Throne";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };

      Service = {
        Type = "simple";
        ExecStart = "${pkgs.throne}/bin/Throne -tray";
        Restart = "on-failure";
        RestartSec = 3;
      };

      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };

    xwayland-satellite = {
      Unit = {
        Description = "Run Xwayland Satellite";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };

      Service = {
        Type = "simple";
        ExecStart = "${pkgs.xwayland-satellite}/bin/xwayland-satellite";
        Restart = "on-failure";
        RestartSec = 3;
      };

      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };

    tmux-session = {
      Unit = {
        Description = "Main tmux session";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };

      Service = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${pkgs.tmux}/bin/tmux new-session -d -s main";
        ExecStop = "${pkgs.tmux}/bin/tmux kill-session -t main";
      };

      Install.WantedBy = [ "graphical-session.target" ];
    };
  };
}
