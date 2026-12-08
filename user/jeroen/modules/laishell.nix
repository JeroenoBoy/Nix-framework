{ inputs, ... }:

{
  imports = [ inputs.laishell.homeManagerModules.default ];

  programs.laishell = {
    enable = true;
    autostart = true;

    settings = {
      theme = "laios";
      terminal = "kitty";

      vim = {
        default_view = "apps";
      };

      bar = {
        enabled = true;
        position = "top";
        floating_islands = true;
        left = [ "battery" "memory" "cpu" "storage" "temp" ];
        center = [ "workspaces" ];
        right = [ "audio" "network" "bluetooth" "clock" "mode_indicator" ];
      };

      wallpaper = {
        directories = [ "~/Documents/Wallpapers" ];
        animation_mode = "auto";
        ac_power_supply = "ACAD";
      };

      power = {
        lock_cmd = "hyprlock";
      };
    };
  };
}
