{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  home.packages = with pkgs; [
    mpvpaper
    hyprpaper # Switch between the 2
    font-manager
    wofi-emoji
    hypridle
    jq
    hyprshot
    playerctl
    alsa-utils
    rofi

    calc

    discord
    vesktop
    pandoc
    texliveFull
    r2modman

    gh
    thunderbird
    obs-studio
    nicotine-plus
    libnotify
    krita
    unityhub
    aseprite
    godot
    pkgs-unstable.godot-mono
    obsidian
    postman

    kdePackages.kdenlive
    kdePackages.qtwayland

    prismlauncher

    yt-dlp
    jellyfin-media-player
    feishin
    spotify
    pwvucontrol

    nautilus
    sushi
    gnome-tweaks
    gnome-themes-extra
    gnome-disk-utility
    gnome-boxes
    gnome-text-editor
    gnome-clocks
    gnome-sound-recorder
    darktable
    seahorse
    eog
    totem
    cheese
    gnome-calculator
    gnomeExtensions.blur-my-shell
    solitaire-tui
    rnote

    gparted
    onlyoffice-desktopeditors
    distrobox
    baobab

    pkgs-unstable.opencode-desktop
    pkgs-unstable.opencode
    pkgs-unstable.t3code
    pkgs-unstable.claude-code
    pkgs-unstable.antigravity-acp
    pkgs-unstable.mistral-vibe

    inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default
  ];
}
