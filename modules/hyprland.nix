{ ... }:

{
  security.polkit.enable = true;
  programs.uwsm.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };
}
