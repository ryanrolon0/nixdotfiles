{
  description = "My nixos flake file";

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lazyvim.url = "github:pfassina/lazyvim-nix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    qylock.url = "github:Darkkal44/qylock";
  };

  outputs = { self, nixpkgs, home-manager, lazyvim, qylock, ... }@inputs: {
    nixosConfigurations.nix-pyre = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = { inherit qylock; };

      modules = [
        ./system/configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            users.rryan = import ./home/home.nix;

            extraSpecialArgs = {
              inherit inputs lazyvim;
            };
          };
        }
      ];
    };
  };
}
