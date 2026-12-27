{ pkgs, ... }: {
  home.packages = with pkgs; [
    # CLI goodies
    bat
    fastfetch
    pfetch-rs

    # Compilers and interpreters
    gcc
    python3

    # Desktop stuffs
    luciole
    
    # Fonts
    nerd-fonts.jetbrains-mono

    # Styles
    bibata-cursors
  ];
}
