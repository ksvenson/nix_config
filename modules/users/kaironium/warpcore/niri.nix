{ config, ... }: {
  config.niri.config = ''
    output "DP-1" {
        mode "2560x1440@144.000"
        scale 1.0
    }
  '';
}

