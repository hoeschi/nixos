# Geräte rund um den Rechner: Drucker, Maus, Eingabe-Remapping.
{den, ...}: {
  den.aspects.system.provides.peripherals = {
    nixos = {pkgs, ...}: {
      services = {
        printing = {
          enable = true;
          drivers = with pkgs; [
            epson-escpr
            epson-escpr2 # Treiber für meinen Epson WF-26xx
          ];
        };

        # Netzwerkdrucker automatisch finden
        avahi = {
          enable = true;
          nssmdns4 = true;
          openFirewall = true;
        };

        ratbagd.enable = true; # Maus-Konfiguration (Backend für piper)
        input-remapper.enable = true;
      };

      environment.systemPackages = with pkgs; [
        piper
        input-remapper
      ];
    };
  };
}
