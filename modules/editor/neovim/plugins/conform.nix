# alejandra: formats Nix files on save (via conform.nvim)
{den, ...}: {
  den.aspects.neovim.provides.conform = {
    homeManager = {pkgs, ...}: {
      programs.nixvim.plugins.conform-nvim = {
        enable = true;
        settings = {
          formatters_by_ft = {
            nix = ["alejandra"];
          };
          formatters = {
            alejandra.command = "${pkgs.alejandra}/bin/alejandra";
          };
          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback";
          };
        };
      };
    };
  };
}
