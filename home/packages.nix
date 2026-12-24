{ pkgs, ... }: {
  home.packages = with pkgs; [
    # CLI goodies
    fastfetch

    # Desktop stuffs
    nautilus
    
    # Fonts
    nerd-fonts.jetbrains-mono
  ];
}
