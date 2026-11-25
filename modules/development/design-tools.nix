# Elektronik- und Software-Entwurf
{den, ...}: {
  den.aspects.development.provides.design-tools = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kicad # Schaltpläne & Platinen
        staruml # UML
        #gaphor
        #freecad
        #bambu-studio
      ];
    };
  };
}
