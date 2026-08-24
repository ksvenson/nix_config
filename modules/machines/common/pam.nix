{ config, pkgs, ... }:
  let
    fastRetry = {
      nodelay = true;
      failDelay = {
        enable = true;
        delay = 200000;  # delay between every attempt (microseconds)
      };
    };
  in {
    security.pam.services = {
      sudo = fastRetry;
      login = fastRetry;
      greetd = fastRetry;
    };
}
