{ lib, ... }:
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
    iconTheme = {
      name = "YAMIS";
    };
  };

  # Noctalia shell
  programs.noctalia = {
    enable = true;
  };
}
