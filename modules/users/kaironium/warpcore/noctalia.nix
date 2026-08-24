{ config, ... }: 
let
  loginBox = "lockscreen-login-box@${config.primaryMonitor}";
  clock = "lockscreen-widget-0000000000000001";
in {
  programs.noctalia.settings = {
    lockscreen_widgets = {
      enabled = true;
      scheme_version = 2;
      widget_order = [
        loginBox
        clock
      ];
      widget = {
        ${loginBox}.settings = {
          show_media = false;
          show_weather = false;
        };
        ${clock}.settings = {
          background = false;
          shadow = false;
        };
      };
    };
  };
}
