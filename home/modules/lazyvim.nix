{ lazyvim, pkgs, ... }:{
  imports = [ lazyvim.homeManagerModules.default ];

  programs.lazyvim = {
    enable = true;
    configFiles = ./lazyvim;

    extras = {
      lang = {
        clangd.enable = true;
        nix.enable = true;
        python.enable = true;
      };
    };

    extraPackages = with pkgs; [
      statix
    ];
  };
}
