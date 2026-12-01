{den, ...}: {
  den.hosts.x86_64-linux.gaia = {
    description = "Main PC (Tower)";
    users.bhoesch.classes = ["homeManager"];
  };

  den.aspects.gaia = {
    includes = [
      den.batteries.hostname

      den.aspects.system.provides.sddm
      den.aspects.system.provides.peripherals
      den.aspects.gui.provides.stylix

      den.aspects.audio
    ];

    nixos = {pkgs, ...}: {
      imports = [
        ./_hardware.nix
      ];

      theming = {
        colorSource = "wallpaper"; # wallpaper or stylix
      };

      # Bootloader: GRUB mit os-prober (listet andere Betriebssysteme mit auf)
      boot.loader = {
        systemd-boot.enable = false;
        efi.canTouchEfiVariables = false;

        grub = {
          enable = true;
          efiSupport = true;
          device = "nodev";

          # Nach EFI/BOOT/BOOTX64.EFI installieren: startet auch ohne NVRAM-Eintrag
          # (geklonte Platte auf neuem Mainboard)
          efiInstallAsRemovable = true;

          useOSProber = true;
        };
      };

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      networking.networkmanager.enable = true;

      services = {
        # BROKEN: sshd startet beim Boot vor docker.service, die Bridge-IP 172.17.0.1
        # existiert dann noch nicht -> "Cannot assign requested address", Dienst failed.
        # Wurde nur für SSH aus Docker-Containern auf den Host gebraucht (seit Juni ungenutzt).
        # Fix falls wieder nötig:
        #   systemd.services.sshd = { after = ["docker.service"]; wants = ["docker.service"]; };
        #openssh = {
        #  enable = true;
        #  listenAddresses = [
        #    {
        #      addr = "172.17.0.1";
        #      port = 22;
        #    }
        #  ];
        #  settings.PasswordAuthentication = false;
        #};

        mullvad-vpn.enable = true;
        resolved.enable = true; # systemd DNS-Resolver
      };

      environment.sessionVariables = {
        PATH = ["$HOME/.local/bin"];
        #CLAUDE_CONFIG_DIR = "$HOME/.config/claude";       # undokumentiert; VSCode-Ext. ignoriert sie
      };

      environment.systemPackages = with pkgs; [
        mullvad-vpn
      ];

      # This value determines the NixOS release from which the default
      # settings for stateful data, like file locations and database versions
      # on your system were taken. It‘s perfectly fine and recommended to leave
      # this value at the release version of the first install of this system.
      # Before changing this value read the documentation for this option
      # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
      system.stateVersion = "25.11"; # Did you read the comment?
    };
  };
}
