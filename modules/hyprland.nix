{ inputs, ... }:

{
  security.polkit.enable = true;
  security.pam.services.laishell = { };
  programs.uwsm.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };
}
