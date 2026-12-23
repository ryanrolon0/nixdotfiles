{ pkgs, ... }: {
  home.packages = with pkgs; [
    # CLI goodies
    fastfetch

    # Desktop stuffs
    nautilus
    
    nerd-fonts.jetbrains-mono
  ];
}
