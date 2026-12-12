{ ... }: {
  imports = [
    ./nixd.nix
    ./bash.nix
    ./python.nix
    ./rust-analyzer.nix
  ];

  programs.nixvim = {
    extraConfigLua = ''
      vim.lsp.inlay_hint.enable(true)
      -- Настройка внешнего вида (отработает только там, где диагностика разрешена)
      vim.diagnostic.config({
        virtual_text = {
          prefix = '●',
          severity_sort = true,
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        float = {
          border = "rounded",
          source = "always",
        },
      })
    '';
  };
}
