{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{

  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    # set the flake package
    package = null;
    # make sure to also set the portal package, so that they are in sync
    portalPackage = null;

    plugins = [
      # TODO: JustinBacher/hyprimate
      # when he fixes his fucking code
      inputs.Hyprspace.packages.${pkgs.stdenv.hostPlatform.system}.Hyprspace
    ];
    xwayland.enable = true;

    configType = "lua";
    settings.config = {
      general."col.inactive_border" = lib.mkForce "rgb(${config.lib.stylix.colors.base00})";
      group."col.border_inactive" = lib.mkForce "rgb(${config.lib.stylix.colors.base00})";
    };

    extraConfig = builtins.readFile ./hypr/hyprland.lua;
  };

  # Not rlly a gtk thing, just making icons work
  gtk = {
    enable = true;
    colorScheme = "dark";

    # theme = {
    #   name = "Breeze-Dark";
    #   package = pkgs.kdePackages.breeze-gtk;
    # };

    iconTheme = {
      name = "YAMIS";
    };
    gtk3 = {
      enable = true;
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
        gtk-decoration-layout = "icon:minimize,maximize,close";
        gtk-modules = "colorreload-gtk-module:window-decorations-gtk-module";
      };
    };
    gtk4 = {
      enable = true;
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
        gtk-decoration-layout = "icon:minimize,maximize,close";
        gtk-modules = "colorreload-gtk-module:window-decorations-gtk-module";
      };
    };
  };

  # Noctalia shell
  imports = [ inputs.noctalia.homeModules.default ];
  programs.noctalia = {
    enable = true;
    settings =
      fromTOML (builtins.readFile ./noctalia/settings.toml)
      // {
        theme.source = lib.mkForce "custom";
      }
      // {
        plugins = {
          enabled = [ "omerfuyar/media-downloader" ];
          source = [
            {
              name = "community";
              kind = "path";
              location = "${inputs.noctalia-community-plugins}";
              enabled = true;
            }
          ];
        };

        plugin_settings = {
          "omerfuyar/media-downloader" = {
            panel_open_near_click = false;
          };
        };
      };
  };

  stylix = {
    targets = {
      noctalia = {
        enable = true;
        fonts.enable = false;
        opacity.enable = false;
        polarity.enable = false;
      };
      hyprland.enable = true;
      firefox = {
        enable = true;
      };
    };
  };
}
