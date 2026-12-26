{ ... }:

{
  imports = [
    ./android/android.nix
    ./audio/audio.nix
    ./boot/boot.nix
    ./desktop/desktop.nix
    ./input/input.nix
    ./locale/locale.nix
    ./network/network.nix
    ./overlays.nix
    ./printing/printing.nix
    ./sync/sync.nix
    ./theme/theme.nix
    ./tools/tools.nix
    ./users/users.nix
    ./virtualization/virtualization.nix
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];

  services.logind.settings.Login = {
    HandlePowerKey = "suspend";
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "25.11";
}
