{ lib, pkgs, config, ... }: {
  options.niri.config = lib.mkOption {
    type = lib.types.lines;
    default = "";
    description = "niri kdl config";
  };

  config.home.packages = with pkgs; [
    xwayland-satellite
  ];

  config.xdg.configFile."niri/config.kdl".source = pkgs.writeTextFile {
    name = "niri-config.kdl";
    text = config.niri.config;
    checkPhase = ''
      ${pkgs.niri}/bin/niri validate --config "$out"
    '';
  };
}
