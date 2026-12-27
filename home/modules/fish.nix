{
  programs.fish = {
    enable = true;

    shellAliases = {
      autoremove = "sudo nix-collect-garbage -d";
      cdnix = "cd ~/nixdotfiles";
      nrs = "sudo nixos-rebuild switch --flake ~/nixdotfiles#nix-pyre";
    };

    shellInit = ''
      set -g fish_greeting
      pfetch
    '';
  };
}
