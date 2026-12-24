{ inputs, ... }: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      battery.warning_threshold = 20;

      location.auto_locate = true;

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";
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
