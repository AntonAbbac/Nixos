{
  description = "NixOS System Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    horizon.url = "github:horizon-rust/horizon";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-plugins-official = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    noctalia-plugins-community = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sysc-greet = {
      url = "github:Nomadcxx/sysc-greet";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    nixos-hardware,
    home-manager,
    stylix,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    inherit (nixpkgs) lib;

    hosts = {
      desktop = {
        users = ["anton"];
        modules = [
          nixos-hardware.nixosModules.common-cpu-amd
          nixos-hardware.nixosModules.common-gpu-amd
        ];
      };
    };

    mkHost = hostname: config:
      lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs hostname;
        };

        modules =
          [
            ./hosts/${hostname}.nix
            ./system
            inputs.disko.nixosModules.disko
            inputs.sysc-greet.nixosModules.default
            stylix.nixosModules.stylix
            home-manager.nixosModules.home-manager
            {
              networking.hostName = hostname;
              system.stateVersion = "26.05";

              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = {
                  inherit inputs hostname;
                };
                users = lib.genAttrs config.users (user: import ./home/${user}.nix);
              };

              programs.nh = {
                enable = true;
                clean = {
                  enable = true;
                  extraArgs = "--keep-since 4d --keep 3";
                };
                flake = "/etc/Nixos";
              };
            }
          ]
          ++ config.modules;
      };
  in {
    nixosConfigurations = lib.mapAttrs mkHost hosts;

    formatter.${system} = pkgs.alejandra;

    devShells.${system}.default = pkgs.mkShell {
      name = "Nixos-dev-shell";
      packages = with pkgs; [
        alejandra
        deadnix
        git
        nh
        statix
      ];
    };
  };
}
