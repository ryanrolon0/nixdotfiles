{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    alacritty
    firefox
    kitty
    vim

#    kdePackages.qt5compat
  ];
}
