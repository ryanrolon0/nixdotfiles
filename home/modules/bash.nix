{
  programs.bash = {
    enable = true;
    
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/nix#nix-pyre";
      autoremove = "sudo nix-collect-garbage -d";
    };
  };
}
