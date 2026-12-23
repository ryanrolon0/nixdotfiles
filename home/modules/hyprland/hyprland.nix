{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    xwayland.enable = true;

    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
