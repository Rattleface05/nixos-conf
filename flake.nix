{
  description = "NixOS configuration with CachyOS kernel";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # kwin-effects-better-blur-dx = {
    #   url = "github:xarblu/kwin-effects-better-blur-dx";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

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

    # Hyprland pinning version
    hyprland = {
      url = "github:hyprwm/Hyprland/v0.57.2";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    Hyprspace = {
      url = "github:KZDKM/Hyprspace/8345bf6f623d486ca3f87f416ccf1412416eef08";

      inputs.hyprland.follows = "hyprland";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.8.0";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-community-plugins = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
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

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    # nur = {
    #   url = "github:nix-community/NUR";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs =
    {
      nixpkgs,
      nix-cachyos-kernel,
      nix-flatpak,
      #nur,
      home-manager,
      stylix,
      hyprland,
      noctalia,
      noctalia-community-plugins,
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
          # nur.modules.nixos.default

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
