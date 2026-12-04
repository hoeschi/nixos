# Neovim, deklarativ über nixvim (Home-Manager-Modul)
{
  den,
  inputs,
  ...
}: {
  den.aspects.editor.provides.neovim = {
    homeManager = {
      imports = [inputs.nixvim.homeModules.nixvim];

      programs.nixvim = {
        enable = true;
        defaultEditor = true; # setzt EDITOR=nvim
        viAlias = true;
        vimAlias = true;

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
  };
}
