{ ... }:

{
  security.polkit.enable = true;
  # PAM service for laishell's built-in lockscreen (`lock.pam_service`).
  security.pam.services.laishell = { };
  programs.uwsm.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };
}
