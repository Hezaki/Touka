{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.vimma.overlays.default ];

  home.packages = [ pkgs.vimma ];
}
