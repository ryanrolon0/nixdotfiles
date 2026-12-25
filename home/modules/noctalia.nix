{ inputs, ... }: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      backdrop.enabled = true;
      battery.warning_threshold = 20;

      location.auto_locate = true;

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "gtk3" "gtk4" "kitty" "luciole" "niri" ];

          enable_community_templates = true;
          community_ids = [ "bat" "lazyvim" "papirus-icons" ];
        };
      };

      weather = {
        enable = true;
        unit = "imperial";
      };

      wallpaper = {
        enabled = true;
        fill_mode = "crop";
        directory = "../../Wallpapers";

        default.path = "../../Wallpapers/g5op.jpg";
      };
    };
  };
}
