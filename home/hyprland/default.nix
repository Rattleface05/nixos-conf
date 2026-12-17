{
  inputs,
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

    plugins = [ ];
    xwayland.enable = true;

    configType = "lua";
    extraConfig = builtins.readFile ./hypr/hyprland.lua;
  };

  # Not rlly a gtk thing, just making icons work
  gtk = {
    enable = true;
    colorScheme = "dark";

    theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };

    iconTheme = {
      name = "YAMIS";
    };
    gtk3 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
      };
    };
    gtk4 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
      };
    };
  };

  # Noctalia shell
  imports = [ inputs.noctalia.homeModules.default ];
  programs.noctalia = {
    enable = true;
    settings = ./noctalia/settings.toml;
  };
}
