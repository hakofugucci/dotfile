{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tapes = {
      url = "github:futurekismo-oss/tapes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tapes-deck = {
      url = "github:LilaccFlowerr/tapes-deck";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.tapes.follows = "tapes";
    };
    yami = {
      url = "github:Trendorin/yami/v4.0.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nix-darwin,
      lanzaboote,
      ...
    }@inputs:
    let
      darwinHome = [ ./home/darwin.nix ];
      nixosHome = [
      inputs.nix-index-database.homeModules.nix-index
      ./home/profiles/unix.nix
      ];
      quickshellHome = [
      inputs.nix-index-database.homeModules.nix-index
      ./home/profiles/quickshell.nix
      ];
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
      darwinConfigurations."hakof" = nix-darwin.lib.darwinSystem {
        modules = [
          ./hosts/darwin/configuration.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = false;
            home-manager.backupFileExtension = "backup";
            home-manager.users.hakof = {
              imports = darwinHome;
            };
          }
        ];
      };

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
        modules = [
          lanzaboote.nixosModules.lanzaboote
          ./hosts/nixos/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = false;
            home-manager.users.hakof = {
              imports = nixosHome;
            };
            home-manager.users.hypr = {
              imports = quickshellHome;
            };
            home-manager.users.niri = {
              imports = quickshellHome;
            };

          }
        ];
      };
      nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
        modules = [
          ./hosts/vm/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = false;
            home-manager.users.hakof = {
              imports = nixosHome;
            };
            home-manager.users.hypr = {
              imports = quickshellHome;
            };
            home-manager.users.niri = {
              imports = quickshellHome;
            };
          }
        ];
      };
    };
}
