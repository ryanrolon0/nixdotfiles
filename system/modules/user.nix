{
  users.users."rryan" = {
    isNormalUser = true;
    description = "Ryan Rolon";
    extraGroups = [ "networkmanager" "wheel" ];
    # packages = with pkgs; [];
  };
}
