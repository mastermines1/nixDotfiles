{
  pkgs,
  inputs,
  settings,
  ...
}: {
  imports =
    [
      ./hardware-configuration.nix
      ../desktop_base
    ]
    ++ (map (m: ../../modules/nix + m) [
      "/gpu/amd-rx570.nix"
      "/wm/${settings.wm}.nix"
      "/style"
    ]);

  users.users.${settings.name} = {
    isNormalUser = true;
    extraGroups = ["kvm" "networkmanager" "wheel" "dialout" "audio" "adbusers" "vboxusers"];
    shell = pkgs.fish;
    ignoreShellProgramCheck = true;
  };

  programs.virt-manager.enable = true;

  users.groups.libvirtd.members = ["${settings.name}"];



  networking = {
    hostName = settings.username + "-desktop";
    firewall = {
      allowedTCPPorts = [22000 8384];
      allowedUDPPorts = [22000 21027 41641];
    };
    nameservers = ["8.8.8.8" "1.1.1.1"];
  };


  virtualisation = {
		virtualbox.host.enable = true;
  };

  hardware.enableAllFirmware = true;

  services = {
    hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
    };

    mullvad-vpn = {
      enable = true;
			gui.enable = true;
    };
    resolved = {
			enable = true;
			dnsovertls = "false";
		};

    tailscale = {
      enable = true;
    };

    syncthing = {
      enable = true;
			user = settings.username;
			configDir = "/home/${settings.username}/.config";
      dataDir = "/home/${settings.username}/sync";
      openDefaultPorts = true;

			settings = {
				options = {
					listenAdresses = [ "default" "0.0.0.0:8384" ];
				};
			};
    };
  };

  programs = {
    steam.enable = true;
    nh = {
      enable = true;
      flake = settings.dotDir;
    };
  };

  fileSystems."/run/mount/HHD" = {
    device = "/dev/disk/by-uuid/68932330-21aa-4e00-81c2-1bd38218bf34";
    fsType = "ext4";
  };

  fileSystems."/run/mount/sync" = {
    device = "/dev/disk/by-uuid/84e84ba4-bb25-46d3-a4c1-0aac369eb09e";
    fsType = "ext4";
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";
}
