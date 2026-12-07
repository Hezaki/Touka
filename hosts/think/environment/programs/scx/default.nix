{ lib, ... }:

{
  services.scx-loader = {
    enable = true;
    config.default_sched = lib.mkForce "scx_lavd";
  };
}
