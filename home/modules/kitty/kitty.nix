{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font Mono";
      size = 11;
    };

    extraConfig = builtins.readFile ./noctalia.conf;

    settings = {
      confirm_os_window_close = 0;
    };

    shellIntegration.enableBashIntegration = true;
  };
}
