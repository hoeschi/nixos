{den, ...}: {
  den.aspects.gui.provides.file-manager = {
    nixos = {pkgs, ...}: {
      services = {
        gvfs.enable = true; # SFTP/SMB in Nemo
        dbus.packages = [pkgs.kdePackages.kio];
      };

      environment.systemPackages = with pkgs; [
        nemo-with-extensions

        kdePackages.dolphin
        kdePackages.ark
        kdePackages.kio-extras
        kdePackages.kded
      ];
    };
  };
}
