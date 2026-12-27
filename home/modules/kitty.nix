{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font Mono";
      size = 11;
    };

    settings = {
      include = "themes/noctalia.conf";
      background_opacity = 0.9;
      background_blur = 1;
      confirm_os_window_close = 0;
      cursor_trail = 1;
    };

    shellIntegration.enableFishIntegration = true;
  };
}
