{ stylix, ... }:
{
  stylix = {
    enable = true;
    image = ./gentoo-abducted-1680x1050.png;
    polarity = "dark";

    targets.grub.enable = false;
  };
}
