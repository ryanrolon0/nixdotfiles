{ pkgs, ... }: {
  home.packages = with pkgs; [
    # CLI goodies
    fastfetch

    # Desktop stuffs
    luciole
    
    # Fonts
    nerd-fonts.jetbrains-mono

    # Styles
    bibata-cursors
  ];
}
