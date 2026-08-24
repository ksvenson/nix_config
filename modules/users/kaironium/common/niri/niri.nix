{ lib, pkgs, config, ... }: {
  options.niri.config = lib.mkOption {
    type = lib.types.lines;
    default = "";
    description = "niri kdl config";
  };

  config.xdg.configFile."niri/config.kdl".text = config.niri.config;

  config.home.packages = with pkgs; [
    xwayland-satellite
  ];
}
