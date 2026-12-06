# Tastenbelegungen für Neovim
{den, ...}: {
  den.aspects.neovim.provides.keymaps = {
    homeManager.programs.nixvim = {
      globals.mapleader = " ";
      keymaps = [
        # Suchhighlight mit <Esc> ausblenden
        {
          mode = "n";
          key = "<Esc>";
          action = "<cmd>nohlsearch<CR>";
        }
      ];
    };
  };
}
