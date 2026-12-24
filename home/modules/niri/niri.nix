{
  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = true;

    extraConfig = builtins.readFile ./config.kdl;
  };
}
