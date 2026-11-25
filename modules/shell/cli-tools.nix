# Kleine Werkzeuge, die man auf jedem Rechner haben will
{den, ...}: {
  den.aspects.shell.provides.cli-tools = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        neovim
        wget
        curl
        jq

        # Archive
        p7zip
        unrar

        # Task-Manager
        btop
        bottom # Aufruf: btm

        # Secrets & Krypto
        sops
        age
        openssl

        gparted # Partitionen (GUI)
      ];
    };
  };
}
