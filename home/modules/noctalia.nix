{ inputs, ... }: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      backdrop.enabled = true;

      bar = {
        default = {
          background_opacity = 0.75;
          capsule = true;
          margin_ends = 0;

          start = [ "workspaces" "wallpaper" "clipboard" "notifications" "active_window" ];
          center = [ "clock" ];
          end = [ "media" "tray" "network" "bluetooth" "brightness" "volume" "battery" "session" ];
        };

        order = [ "default" ];
      };

      battery.warning_threshold = 20;

      desktop_widgets.enabled = false;

      location.auto_locate = true;

      shell = {
        date_format = "%A, %x";
        time_format = "{:%I:%M%p}";

        panel.transparency_mode = "soft";
      };

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "btop" "gtk3" "gtk4" "kitty" "luciole" "niri" ];

          enable_community_templates = true;
          community_ids = [ "bat" "lazyvim" "papirus-icons" "pywalfox" "starship" "zed" ];
        };
      };

      wallpaper = {
        enabled = true;
        fill_mode = "crop";
        directory = "../../Wallpapers";

        default.path = "../../Wallpapers/g5op.jpg";
      };

      weather = {
        enable = true;
        unit = "imperial";
      };

      widget = {
        clock.format = "{:%a %d, %I:%M%p}";

        media.hide_when_no_media = true;
      };
    };
  };
}
