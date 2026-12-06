{
  description = "NixOS configuration with CachyOS kernel";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    kwin-effects-better-blur-dx = {
      url = "github:xarblu/kwin-effects-better-blur-dx";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lazyvim = {
      url = "github:pfassina/lazyvim-nix";
    };

    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    twintail = {
      url = "github:Yuna404/TwintailFlake";
    };

    minegrub-theme.url = "github:Lxtharia/minegrub-theme";

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nix-cachyos-kernel,
      nix-flatpak,
      hyprland,
      hyprland-plugins,
      nur,
      home-manager,
      stylix,
      lazyvim,
      aagl,
      twintail,
      minegrub-theme,
      nix-vscode-extensions,
      nix-index-database,
      ...
    }@inputs:
    {

      nixosConfigurations.cratita = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = { inherit inputs; };

        modules = [
          # Your normal NixOS configuration
          ./configuration.nix

          # Minegrub
          minegrub-theme.nixosModules.default

          # Nix-Flatpak
          nix-flatpak.nixosModules.nix-flatpak

          # CachyOS kernel overlay
          {
            nixpkgs.overlays = [
              # Use the exact nixpkgs revision as defined in this repo to ensure binary cache hits.
              nix-cachyos-kernel.overlays.pinned

              # Alternatively, use nixpkgs from your environment, nixpkgs.config will apply.
              # Note: may not hit binary cache; kernel will need to be built locally.
              # nix-cachyos-kernel.overlays.default

              # Only use one of the two overlays!

            ];

            nix.settings.extra-substituters = [ "https://cache.lantian.pub/lantian" ];
            nix.settings.extra-trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];

          }

          # Hyprland Cachix
          {
            nix.settings = {
              substituters = [ "https://hyprland.cachix.org" ];
              trusted-substituters = [ "https://hyprland.cachix.org" ];
              trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];
              # Required so non-root users are allowed to use the above substituter/keys.
              # Use @wheel for all sudo users, or list your username explicitly.
              trusted-users = [
                "root"
                "@wheel"
              ];
            };
          }

          # Anime Team config
          {
            imports = [ aagl.nixosModules.default ];
            nix.settings = aagl.nixConfig; # Set up Cachix
            programs.anime-game-launcher.enable = true; # Adds launcher and /etc/hosts rules
            programs.anime-games-launcher.enable = false;
            programs.honkers-railway-launcher.enable = true;
            programs.honkers-launcher.enable = false;
            programs.wavey-launcher.enable = false;
            programs.sleepy-launcher.enable = true;
          }

          # Nix VS Code Extensions
          {
            nixpkgs.overlays = [
              nix-vscode-extensions.overlays.default
            ];
          }

          # Nix User Repo enabling
          nur.modules.nixos.default

          # Home Manager
          home-manager.nixosModules.default
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              backupFileExtension = "-backup";
              users.dumi = import ./home;

            };
          }

          # Stylix
          stylix.nixosModules.stylix

          #Nix-index database
          nix-index-database.nixosModules.default

        ];
      };

    };

}
