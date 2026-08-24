{ config, ... }: {
  config.niri.config = ''
    screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

    gestures {
      hot-corners {
        off
      }
    }
  '';
}
