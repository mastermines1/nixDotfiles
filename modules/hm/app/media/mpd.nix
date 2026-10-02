{
  pkgs,
  lib,
  config,
  ...
}: {
  services.mpd = {
    enable = true;
    package = pkgs.mpd;
    musicDirectory = "${config.home.homeDirectory}/music";
    playlistDirectory = "${config.home.homeDirectory}/music/Playlists";
    # extraConfig = ''
    #   audio_output {
    #     type "alsa"
    #     name "My ALSA"
    #     # device			"hw:0,0"	# optional
    #     # format			"44100:16:2"	# optional
    #     mixer_type		"hardware"
    #     mixer_device	"default"
    #     mixer_control	"PCM"
    #   }
    # '';
  };
  services.mpd-mpris = {
    enable = true;
    mpd.useLocal = true;
  };
  home.packages = with pkgs; [
		mpd-discord-rpc
    rmpc
    mpc
    beets
  ];

  home.file.".config/inori/config.toml".text = ''
    qwerty_keybindings = true
    [keybindings]
    toggle_playpause = ["<space>", "p"]
    previous_song = "H"
    next_song = "L"
    # seek = "<right>"
    # seek_backwards = "<left"
    # toggle_panel = "f"
    # fold = "K"
  '';
}
