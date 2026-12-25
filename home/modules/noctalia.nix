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
          start = [ "wallpaper" "clipboard" "notifications" "workspaces" "media" ];
          center = [ "clock" ];
          end = [ "tray" "network" "bluetooth" "brightness" "volume" "battery" ];
        };

        order = [ "default" ];
      };

      battery.warning_threshold = 20;

      location.auto_locate = true;

      shell = {
        time_format = "{:%I:%M%p}";
        date_format = "%A, %x";
      };

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "gtk3" "gtk4" "kitty" "luciole" "niri" ];

          enable_community_templates = true;
          community_ids = [ "bat" "lazyvim" "papirus-icons" "pywalfox" ];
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
