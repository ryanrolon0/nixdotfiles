{ ... }: {
  imports = [
    ./modules/default.nix
    ./packages.nix
  ];

  programs.home-manager.enable = true;

  home = {
    username = "rryan";
    homeDirectory = "/home/rryan";
    stateVersion = "26.11";
  };
}
