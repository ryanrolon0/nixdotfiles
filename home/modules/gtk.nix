{ pkgs, ... }:
{
  gtk = {
    enable = true;
    gtk4.theme = null;

    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };
}
