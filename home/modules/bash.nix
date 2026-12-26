{
  programs.bash = {
    enable = true;
    enableCompletion = true;

    initExtra = ''
      pfetch
    '';
    
    shellAliases = {
      autoremove = "sudo nix-collect-garbage -d";
      cdnix = "cd ~/nixdotfiles";
      nrs = "sudo nixos-rebuild switch --flake ~/nixdotfiles#nix-pyre";
    };
  };
}
