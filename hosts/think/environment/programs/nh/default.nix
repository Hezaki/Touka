{ inputs, pkgs, ... }:
let
  unstableNom = inputs.nix-output-monitor.packages.${pkgs.stdenv.hostPlatform.system}.default;

  nh = pkgs.nh.override {
    nix-output-monitor = unstableNom;
  };
in
{
  programs.nh = {
    enable = true;
    package = nh;
    clean.enable = true;
    flake = "/home/hezaki/Downloads/Repository/touka/";
  };
}
