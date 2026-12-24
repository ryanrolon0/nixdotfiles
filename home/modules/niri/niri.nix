{
  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = true;

    settings = {
      cursor = {
        xcursor-theme = "Bibata-Modern-Ice";
        xcursor-size = 24;
        hide-when-typing = {};
      };
    };

    extraConfig = builtins.readFile ./config.kdl;
  };
}
