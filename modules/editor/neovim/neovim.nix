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
      den.aspects.neovim.provides.cua

      # Plugins
      den.aspects.neovim.provides.which-key
      den.aspects.neovim.provides.conform
    ];

    homeManager = {pkgs, ...}: {
      imports = [inputs.nixvim.homeModules.nixvim];

      programs.nixvim = {
        enable = true;
        defaultEditor = true; # setzt EDITOR=nvim
        viAlias = true;
        vimAlias = true;

        # Colors from Noctalia's "neovim" template (lua/matugen.lua).
        # apply.sh greps init.lua for the single-quoted call; nixvim reformats
        # code to double quotes, so the marker lives in a Lua comment.
        extraPlugins = [pkgs.vimPlugins.base16-nvim];
        extraConfigLua = ''
          -- pcall(require, 'matugen')
          local ok, matugen = pcall(require, 'matugen')
          if ok then matugen.setup() end
        '';
      };
    };
  };
}
