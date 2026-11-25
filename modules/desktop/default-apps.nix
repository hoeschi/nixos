{den, ...}: {
  den.aspects.gui.provides.default-apps = {
    nixos = {
      # Standard-Apps nach Dateityp (MIME-Typ, nicht Dateiendung).
      # Landet in /etc/xdg/mimeapps.list. Einträge in der User-Datei
      # ~/.config/mimeapps.list haben Vorrang, falls dort gesetzt.
      # MIME-Typ einer Datei prüfen: xdg-mime query filetype <datei>
      xdg.mime.defaultApplications = {
        # Ordner aus anderen Apps (z.B. Prism "Mods-Ordner öffnen")
        # in Nemo statt in VS Code öffnen
        "inode/directory" = "nemo.desktop";
        "application/x-gnome-saved-search" = "nemo.desktop";

        # Text- und Konfigurationsdateien in Kate öffnen
        "text/plain" = "org.kde.kate.desktop"; # .txt .conf .cfg .ini (auch .ino, CMakeLists.txt)
        "text/x-log" = "org.kde.kate.desktop"; # .log
        "text/markdown" = "org.kde.kate.desktop"; # .md

        # Programmier-Dateien in VS Code öffnen
        "text/x-python" = "code.desktop"; # .py
        "application/x-ipynb+json" = "code.desktop"; # .ipynb
        "text/x-nix" = "code.desktop"; # .nix
        "text/x-shellscript" = "code.desktop"; # .sh
        "text/x-csrc" = "code.desktop"; # .c
        "text/x-chdr" = "code.desktop"; # .h
        "text/x-c++src" = "code.desktop"; # .cpp
        "text/x-c++hdr" = "code.desktop"; # .hpp
        "text/x-cmake" = "code.desktop"; # .cmake
        "text/x-makefile" = "code.desktop"; # Makefile .mk
        "text/rust" = "code.desktop"; # .rs
        "text/x-go" = "code.desktop"; # .go
        "text/x-java" = "code.desktop"; # .java
        "text/x-lua" = "code.desktop"; # .lua
        "text/javascript" = "code.desktop"; # .js
        "text/vnd.trolltech.linguist" = "code.desktop"; # .ts (wird als Qt-Übersetzung erkannt)
        "text/css" = "code.desktop"; # .css
        "application/json" = "code.desktop"; # .json
        "application/yaml" = "code.desktop"; # .yaml .yml
        "application/toml" = "code.desktop"; # .toml
        "application/xml" = "code.desktop"; # .xml
      };
    };
  };
}
