{ pkgs, ... }:

{
  home.packages = [
    (pkgs.texliveSmall.withPackages (ps: with ps; [
      scheme-small
      collection-latexextra
      collection-fontsrecommended
      collection-fontsextra
      latexmk
    ]))
  ];
}
