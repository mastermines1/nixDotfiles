{
  pkgs,
  lib,
  settings,
  ...
}: {
  imports = [
    ../scripts/power-menu.nix
    ../scripts/workspaces.nix
    ../wayland.nix
    ../../app/desktop/${settings.bar}
    ../../app/desktop/kanshi
  ];

  home.packages = with pkgs; [
    xdg-desktop-portal-hyprland
    wl-clipboard
    cliphist
    slurp
    hyprshot
		hyprsunset
		hyprpaper
  ];

  programs.hyprlock = {
    enable = true;
  };

  # Config
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    systemd.enable = true;
    extraLuaFiles = {
			"00-vars" = ./include/vars.lua;
			"autostart" = ./include/autostart.lua;
			"binds" = ./include/binds.lua;
			"general" = ./include/general.lua;
			"monitors" = ./include/monitors.lua;
			"windows" = ./include/windows.lua;
			"workspaces" = ./include/workspaces.lua;
    };
  };
}
