{ ... }: {
  imports = [
    ./ui
    ./lsp
    ./utils
    ./plugins
    ./keymaps.nix
    ./options.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

  };
}
