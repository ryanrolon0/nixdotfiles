{ pkgs, ... }:{
  users.users."rryan" = {
    isNormalUser = true;
    description = "Ryan Rolon";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };
}
