# Tastenbelegungen für Neovim
{den, ...}: {
  den.aspects.neovim.provides.keymaps = {
    homeManager.programs.nixvim.keymaps = [
      # Suchhighlight mit <Esc> ausblenden
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<CR>";
      }
    ];
  };
}
