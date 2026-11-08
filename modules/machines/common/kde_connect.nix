# Source: https://nekomangini.github.io/post/setting-up-kdeconnect-on-nixos/
{ config, ... }: {
  # KDE Connect - System Firewall Configuration
  # Opens the required TCP/UDP ports for device discovery and communication.
  networking.firewall = rec {
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
    allowedUDPPortRanges = allowedTCPPortRanges; # Same range for UDP discovery
  };
}
