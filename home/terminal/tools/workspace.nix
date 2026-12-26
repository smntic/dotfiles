{ pkgs, inputs, ... }:

{
  home = {
    packages = [
      inputs.workspace.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
