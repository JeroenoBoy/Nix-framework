{ ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      "org.gnome.gitlab.wwarner.Solitaire"
    ];
  };
}
