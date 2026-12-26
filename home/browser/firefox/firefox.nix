{ inputs, config, ... }:

{
  imports = [
    ./extensions.nix
    ./policies.nix
    ./preferences.nix
    ./profiles.nix
  ];

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
  };

  stylix.targets.firefox.profileNames = [ "default" ];
}
