{ config, ... }: {
  config.niri.config = ''
    spawn-at-startup "noctalia"
    spawn-at-startup "xwayland-satellite"
  '';
}
