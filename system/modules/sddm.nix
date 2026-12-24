{ pkgs, qylock, ... }:{
  imports = [
    qylock.nixosModules.default
  ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    autoNumlock = true;

    extraPackages = with pkgs; [
      kdePackages.qt5compat
    ];
  };

  programs.qylock = {
    enable = true;
    theme = "pixel-munchlax";
    quickshell.enable = false;
  };
}
