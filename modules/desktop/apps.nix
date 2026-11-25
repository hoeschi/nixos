# Alltags-Programme ohne eigenes Thema
{den, ...}: {
  den.aspects.gui.provides.apps = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        _1password-gui
        whatsapp-electron
        obsidian # Notizen
        mullvad-browser
        #onlyoffice-desktopeditors
        #zotero # Literaturverwaltung
        #rustdesk # Remote-Zugriff auf Laptop
      ];
    };
  };
}
