{ lib, config, ... }: {
  options.primaryMonitor = lib.mkOption {
    type = lib.types.str;
    default = "DP-1";
    description = "Primary Monitor";
  };

  config.niri.config = ''
    output "${config.primaryMonitor}" {
        mode "2560x1440@143.856"
        scale 1.0
    }
  '';
}
