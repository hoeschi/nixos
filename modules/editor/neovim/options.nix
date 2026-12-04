# Grundeinstellungen für Neovim
{den, ...}: {
  den.aspects.neovim.provides.options = {
    homeManager.programs.nixvim = {
      globals.mapleader = " ";

      opts = {
        number = true;
        relativenumber = true;

        tabstop = 4;
        shiftwidth = 4;
        expandtab = true;
        smartindent = true;

        ignorecase = true;
        smartcase = true;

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
