{ pkgs, ... }:

{
  imports = [
    ./wireshark.nix
  ];

  environment.systemPackages = [
    pkgs.mutagen
  ];

  networking = {
    networkmanager.enable = true;
    hostName = "x13";
  };

  services.openssh = {
    enable = true;
    ports = [ 22 ];
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = true;
    };
  };

  networking.firewall.allowedUDPPorts = [ 47998 49100 ];
}
