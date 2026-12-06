# Grundeinstellungen für Neovim
{den, ...}: {
  den.aspects.neovim.provides.options = {
    homeManager.programs.nixvim = {
      opts = {
        fileencoding = "utf-8"; # File encoding
        fileformat = "unix"; # Use \n for line endings
        hidden = true; # When buffer goes out of sight, don't delete it
        ignorecase = true; # Ignore case in search patterns

        list = true; # Modify the look of some common special characters
        listchars = {
          tab = " ";
          trail = "·";
          #lead = "·";
          #leadmultispace = "│ "; # hst prio vor lead
        }; # Highlight usage of tabs with arrows & hint at trailing whitespace

        number = true;
        relativenumber = true;

        tabstop = 2;
        shiftwidth = 2;
        expandtab = true;
        showtabline = 2; # Always show tabs
        smartcase = true; # Case-insensitive search when string doesn't start with uppercase character
        smartindent = true; # Smarter indentation

        scrolloff = 8;
        signcolumn = "yes";
        termguicolors = true;
        undofile = true;
      };

      # System-Zwischenablage unter Wayland
      clipboard = {
        register = "unnamedplus";
        providers.wl-copy.enable = true;
      };
    };
  };
}
