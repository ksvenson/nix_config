{ inputs, config, ... }: {
  imports = [ inputs.noctalia-greeter.nixosModules.default ];
  programs.noctalia-greeter = {
    enable = true;
    settings = {
      appearance = {
        scheme = "Synced";
        palette = builtins.fromJSON (builtins.readFile ./Oxocarbon.json);
      };
    };
  };
}

