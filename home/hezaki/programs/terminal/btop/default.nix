{ pkgs, ... }:
{
  programs.btop = {
    enable = true;
    package = pkgs.btop.override { rocmSupport = true; };
    settings = {
      vim_keys = true;
      base_10_sizes = true;
      shown_boxes = "cpu proc";
      proc_sorting = "memory";
      proc_aggregate = true;
      proc_tree = true;
      proc_cpu_graphs = false;
    };
  };
}
