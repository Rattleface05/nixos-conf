{ ... }:
{
  # BASH
  programs.bash = {
    enable = true;
    shellAliases = {
      "flake-rebuild" = "nh os switch --impure";
      "flake-update" = "sudo nix flake update --flake $HOME/nixos-conf/";
      "flake-test" = "nh os test --impure";
    };
    bashrcExtra = builtins.readFile ./.bashrc;
  };

}
