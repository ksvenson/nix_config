{ config, ... }: {
  config.niri.config = ''
    workspace "${config.workspaces.ws1}"
    workspace "${config.workspaces.ws2}"
    workspace "${config.workspaces.ws3}"
    workspace "${config.workspaces.ws4}"
    workspace "${config.workspaces.ws5}"
    workspace "${config.workspaces.ws6}"
    workspace "${config.workspaces.ws7}"
    workspace "${config.workspaces.ws8}"
    workspace "${config.workspaces.ws9}"
  '';
}
