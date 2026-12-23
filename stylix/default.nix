{ lib, pkgs, ... }:
{
  stylix = {
    enable = true;
    image = ./wallpps/GEMALERT.png;
    polarity = "dark";

    targets = {
      grub.enable = false;
    };

    cursor = {
      name = "Breeze_Light";
      package = pkgs.kdePackages.breeze;
      size = 24;
    };

    icons = {
      enable = true;
      dark = "YAMIS";
      light = "YAMIS";
    };

    fonts = {
      monospace = {
        name = "JetBrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };

      sansSerif = {
        name = "Noto Sans";
        package = pkgs.noto-fonts;
      };
      serif = {
        name = "Noto Serif";
        package = pkgs.noto-fonts;
      };

      sizes.applications = 10;
      sizes.terminal = 12;
    };

  };
}
