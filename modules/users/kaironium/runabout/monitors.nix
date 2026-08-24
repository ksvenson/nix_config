{ lib, config, ... }: {
  options.primaryMonitor = lib.mkOption {
    type = lib.types.str;
    default = "eDP-1";
    description = "Primary Monitor";
  };

  config.niri.config = ''
    output "${config.primaryMonitor}" {
        scale 0.9
    }
  '';
}
