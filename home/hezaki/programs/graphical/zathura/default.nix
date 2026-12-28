{ pkgs, ... }:

{
  programs.zathura = {
    enable = true;

    package = (
      pkgs.zathura.override {
        plugins = with pkgs.zathuraPkgs; [ zathura_pdf_mupdf ];
      }
    );

    extraConfig = ''
      set font JetBrainsMono
      set selection-clipboard clipboard
      set guioptions none

      map D set "first-page-column 1:2"
      map D set "guioptions"
    '';
  };
}
