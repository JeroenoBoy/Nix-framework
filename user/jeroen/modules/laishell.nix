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
        lock_cmd = "laishell lock";
        hibernate_cmd = "sh -c 'laishell lock & sleep 1 && systemctl hibernate'";
      };

      # Built-in lockscreen (`laishell lock`), same layout as the old hyprlock config.
      lock = {
        pam_service = "laishell"; # security.pam.services.laishell in modules/hyprland.nix
        background = "screenshot"; # screenshot | wallpaper | color | image
        blur = 8;
        dim = 0.2;
        grace = 0;
        fade_in_ms = 200;
        input = {
          width = 200;
          height = 50;
          y = -200;
          placeholder = "Papers Please!";
          fail_text = "Wrong password";
          border_color = "accent";
        };
        labels = [
          {
            text = "{time}";
            font_size = 25;
            valign = "top";
            y = -20;
            update = 1;
          }
          {
            text = ''Hi, <span foreground="{accent}">{user}</span> :)'';
            font_size = 50;
            y = 350;
          }
          {
            text = "Are you not me?";
            font_family = "CaskaydiaCove Nerd Font SemiBold Italic";
            font_size = 30;
            y = 190;
          }
          {
            text = "Fuck off!";
            font_family = "CaskaydiaCove Nerd Font Black Italic";
            font_size = 100;
            y = 25;
          }
          {
            text = "Kindly.";
            font_family = "CaskaydiaCove Nerd Font Italic";
            font_size = 15;
            y = -50;
          }
        ];
      };

      # Auto lock / screen off / suspend (replaces hypridle). Change these live from the
      # overlay with leader `l` (Lock & Idle); changes made there override these values.
      idle = {
        enabled = true;
        auto_lock = true;
        lock_after = 120;
        screen_off_after = 400;
        suspend_after = 600;
        lock_before_sleep = true;
        respect_inhibitors = true;
      };

      # Built-in polkit agent (replaces hyprpolkitagent).
      polkit = {
        enabled = true;
        show_details = true;
      };
    };
  };
}
