# Neovim, deklarativ über nixvim (Home-Manager-Modul).
# Teil-Aspects liegen unter den.aspects.neovim.provides.* (options.nix, keymaps.nix, …)
{
  den,
  inputs,
  ...
}: {
  den.aspects.editor.provides.neovim = {
    includes = [
      den.aspects.neovim.provides.options
      den.aspects.neovim.provides.keymaps
    ];

    homeManager = {
      imports = [inputs.nixvim.homeModules.nixvim];

      programs.nixvim = {
        enable = true;
        defaultEditor = true; # setzt EDITOR=nvim
        viAlias = true;
        vimAlias = true;
      };
    };
  };
}
