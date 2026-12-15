{
  description = "Bunny NixOS";

  inputs = {
    # Nixpkgs
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nbfc-linux = {
      url = "github:nbfc-linux/nbfc-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    awww = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://codeberg.org/LGFae/awww";
    };

    quickshell = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    };

    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
  };

  outputs = inputs @ {self, ...}: let
    system = "x86_64-linux";
    unstableOverlay = final: prev: {
      cloudflare-warp = (import inputs.nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      }).cloudflare-warp;
    };
    pkgs = import inputs.nixpkgs {
      inherit system;

      overlays = [
        inputs.neovim-nightly-overlay.overlays.default
        unstableOverlay
      ];
    };
    helpers = import ./lib { inherit pkgs; lib = inputs.nixpkgs.lib; };
  in {
    nixosConfigurations = {
      bunny = inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {inherit inputs helpers;};

        modules = [
          {
            nixpkgs.overlays = [
              inputs.neovim-nightly-overlay.overlays.default
              unstableOverlay
            ];
          }
          ./hosts/bunny/configuration.nix

          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";
            home-manager.extraSpecialArgs = { inherit inputs helpers; };
            home-manager.users.bunny = import ./home/bunny/home.nix;
          }

          ({ pkgs, helpers, ... }: {
            environment.systemPackages = [
              helpers.mkRebuildScript
            ];
          })
        ];
      };
    };

    # First rebuild on a fresh install: sudo nix run ~/dotfiles#rebuild
    packages.${system}.rebuild = helpers.mkRebuildScript;
  };
}
