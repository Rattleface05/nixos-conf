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

    settings = {
      mod = {
        _var = "SUPER";
      };

      config = {
        general = {
          gaps_in = 5;
          gaps_out = 20;
          border_size = 2;
        };

        decoration = {
          rounding = 10;
        };
      };

      bind = [
        {
          _args = [
            (lib.generators.mkLuaInline /* lua */ "mod .. \" + Q\"")
            (lib.generators.mkLuaInline /* lua */ "hl.dsp.window.close()")
            { locked = true; }
          ];
        }
        {
          _args = [
            "SUPER + RETURN"
            (lib.generators.mkLuaInline /* lua */ "hl.dsp.exec_cmd(\"ghostty\")")
          ];
        }
        {
          _args = [
            "ALT + R"
            (lib.generators.mkLuaInline /* lua */ "hl.dsp.submap(\"resize\")")
          ];
        }
      ];

      define_submap = {
        _args = [
          "resize"
          (lib.generators.mkLuaInline
            /* lua */ "function()\n hl.bind(\"right\", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })\n  hl.bind(\"left\", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })\n  hl.bind(\"escape\", hl.dsp.submap(\"reset\"))\nend"
          )
        ];
      };

      window_rule = {
        match.class = "ghostty";
        border_size = 2;
      };

      on = {
        _args = [
          "hyprland.start"
          (lib.generators.mkLuaInline "function()\n  hl.exec_cmd(\"waybar\")\nend")
        ];
      };
    };
  };

  programs.waybar = {
    enable = true;
  };
}
