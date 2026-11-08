{ pkgs, config, ... }: {
  # KDE Connect - User Service Configuration
  # Enables the background daemon and system tray indicator for the current user.
  services.kdeconnect = {
    enable = true;
    package = pkgs.kdePackages.kdeconnect-kde; # The modern Qt6-based version
  };
}

