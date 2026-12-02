{
  pkgs,
  settings,
	inputs,
  ...
}: {
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  home = {
    username = settings.username;
    homeDirectory = "/home/${settings.username}";
    stateVersion = "24.05";
  };

  imports =
    [
      ../laptop_base/home.nix
    ]
    ++ (map (m: ../../modules/hm + m) [
      /app/editors/${settings.editor}
      /app/media/mpv.nix
      /app/media/mpd.nix
      # /app/music-creation/reaper
      /wm/${settings.wm}.nix
      /style
    ]);
  services = {
  };

  home.packages = with pkgs; [
    #files
    baobab
    gnome-disk-utility
    file-roller

    thunderbird

    yt-dlp
    # spotify-qt
    librespot

    #WINE
    wine
    # bottles

    #games
    # legendary-gl
    prismlauncher
    gamemode

    #messages
    discord
    karere

    qbittorrent
    distrobox
    bubblewrap
    fuse-overlayfs

    nicotine-plus
    kid3

    gimp
    dooit
    zathura

    # obsidian
    # jupyter

    inputs.waterfox.packages."${system}".default
  ];
}
