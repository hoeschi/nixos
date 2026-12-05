# which-key: zeigt nach einem Tastendruck (z. B. Leertaste) alle möglichen Fortsetzungen
{den, ...}: {
  den.aspects.neovim.provides.which-key = {
    homeManager.programs.nixvim = {
      opts.timeoutlen = 300; # ms bis das Popup erscheint

      plugins.which-key = {
        enable = true;
        settings.preset = "modern";
      };
    };
  };
}
