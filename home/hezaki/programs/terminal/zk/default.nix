{ pkgs, ... }:

{
  programs.zk = {
    enable = true;
    settings = {
      tool = {
        shell = "${pkgs.fish}/bin/fish";
      };
    };
  };
}
