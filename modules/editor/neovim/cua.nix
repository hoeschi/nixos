# CUA-Steuerung: Ctrl+C/V/Z/S, Shift+Pfeil markiert usw. – wie in normalen Editoren.
# Abschalten: Include in neovim.nix entfernen.
{den, ...}: {
  den.aspects.neovim.provides.cua = {
    homeManager.programs.nixvim = {
      opts = {
        keymodel = "startsel,stopsel"; # Shift+Pfeil startet Markierung, Pfeil beendet sie
        selectmode = "mouse,key"; # Markierung im Select-Modus: Tippen ersetzt sie
        selection = "exclusive"; # Zeichen unter dem Cursor gehört nicht zur Markierung (wie in normalen Editoren)
        whichwrap = "<,>,[,]"; # Pfeil links/rechts springt über Zeilenenden
        confirm = true; # :q fragt "Speichern?" statt Fehler
        cursorline = true;
      };

      keymaps = [
        # Speichern
        {
          mode = ["n" "i" "v"];
          key = "<C-s>";
          action = "<cmd>w<CR>";
        }

        {
            mode = ["n" "i" "v"];
            key = "<C-q>";
            action = "<cmd>q<CR>";
        }


        # Kopieren / Ausschneiden / Einfügen (Clipboard = unnamedplus)
        {
          mode = "v";
          key = "<C-c>";
          action = "y";
        }
        {
          mode = "v";
          key = "<C-x>";
          action = "d";
        }
        {
          mode = ["n" "v"];
          key = "<C-v>"; # Block-Markierung von Vim liegt weiterhin auf <C-q>
          action = "P"; # in v: ersetzt Markierung, Clipboard bleibt erhalten
        }
        {
          mode = "i";
          key = "<C-v>";
          action = "<C-r><C-o>+"; # wörtlich einfügen, ohne Auto-Einrückung
        }

        # Alles markieren
        {
          mode = "n";
          key = "<C-a>";
          action = "ggVG";
        }
        {
          mode = ["i" "v"];
          key = "<C-a>";
          action = "<Esc>ggVG";
        }

        # Rückgängig / Wiederholen
        {
          mode = "n";
          key = "<C-z>";
          action = "u";
        }
        {
          mode = "i";
          key = "<C-z>";
          action = "<C-o>u";
        }
        {
          mode = "n";
          key = "<C-y>";
          action = "<C-r>";
        }
        {
          mode = "i";
          key = "<C-y>";
          action = "<C-o><C-r>";
        }

        # Zeilen verschieben (Alt+↑/↓)
        {
          mode = "n";
          key = "<A-Up>";
          action = "<cmd>m .-2<CR>==";
        }
        {
          mode = "n";
          key = "<A-Down>";
          action = "<cmd>m .+1<CR>==";
        }
        {
          mode = "v";
          key = "<A-Up>";
          action = ":m '<-2<CR>gv=gv";
        }
        {
          mode = "v";
          key = "<A-Down>";
          action = ":m '>+1<CR>gv=gv";
        }

        # Einrücken mit Tab, Markierung bleibt
        {
          mode = "v";
          key = "<Tab>";
          action = ">gv";
        }
        {
          mode = "v";
          key = "<S-Tab>";
          action = "<gv";
        }

        # Suche
        {
          mode = "n";
          key = "<C-f>";
          action = "/";
        }
        {
          mode = "i";
          key = "<C-f>";
          action = "<Esc>/";
        }

        # Kommentieren (eingebautes gc; je nach Terminal kommt Ctrl+/ als <C-_> an)
        {
          mode = "n";
          key = "<C-/>";
          action = "gcc";
          options.remap = true;
        }
        {
          mode = "v";
          key = "<C-/>";
          action = "gc";
          options.remap = true;
        }
        {
          mode = "n";
          key = "<C-_>";
          action = "gcc";
          options.remap = true;
        }
        {
          mode = "v";
          key = "<C-_>";
          action = "gc";
          options.remap = true;
        }
      ];
    };
  };
}
