{
  pkgs,
  inputs,
  settings,
  ...
}: {
  imports =
    [
      ./hardware-configuration.nix
      ../laptop_base
    ]
    ++ (map (m: ../../modules/nix + m) [
      # /wm/${settings.wm}.nix
      /style
    ]);
  #tets
  boot.initrd.kernelModules = [
    "amdgpu"
    "hid-sony"
    "hid-playstation"
  ];
  users.users.${settings.name} = {
    isNormalUser = true;
    shell = pkgs.fish;
    ignoreShellProgramCheck = true;
    extraGroups = ["networkmanager" "wheel" "dialout" "audio" "input" "vboxusers"];
  };

  environment.pathsToLink = ["/share/applications" "/share/xdg-desktop-portal"];
  networking = {
    hostName = settings.username + "-" + settings.profile;
    firewall = {
      allowedTCPPorts = [22000 8384 80 53];
      allowedUDPPorts = [22000 21027 41641 80 53];
    };
    nameservers = [
      "8.8.8.8"
      "1.1.1.1"
    ];
  };

  virtualisation = {
		virtualbox.host.enable = true;
  };

  hardware.enableAllFirmware = true;

  services = {
    logind.settings.Login.HandlePowerKey = "ignore";
    resolved.enable = true;
    hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
    };

    mullvad-vpn = {
      enable = true;
			gui.enable = true;
    };

    tailscale = {
      enable = true;
    };
    syncthing = {
      enable = true;
      user = settings.username;
      configDir = "/home/${settings.username}/.config";
      dataDir = "/home/${settings.username}/sync";
    };
    udev.packages = [
      (pkgs.writeTextFile {
        name = "xilinx-dilligent-usb-udev";
        destination = "/etc/udev/rules.d/52-xilinx-digilent-usb.rules";
        text = ''
          ATTR{idVendor}=="1443", MODE:="666"
          ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", MODE:="666"
        '';
      })
      (pkgs.writeTextFile {
        name = "xilinx-pcusb-udev";
        destination = "/etc/udev/rules.d/52-xilinx-pcusb.rules";
        text = ''
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="0008", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="0007", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="0009", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="000d", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="000f", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="0013", MODE="666"
          ATTR{idVendor}=="03fd", ATTR{idProduct}=="0015", MODE="666"
        '';
      })
      (pkgs.writeTextFile {
        name = "xilinx-ftdi-usb-udev";
        destination = "/etc/udev/rules.d/52-xilinx-ftdi-usb.rules";
        text = ''
          ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Xilinx", MODE:="666"
        '';
      })
    ];
  };

  fileSystems."/run/mount/sync" = {
    device = "/dev/disk/by-uuid/ee6e7bb1-d264-47b3-baf3-330c9445cf1c";
    fsType = "ext4";
  };

  programs = {
    steam.enable = true;
    nh = {
      enable = true;
      flake = settings.dotDir;
    };
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "24.05";
}
