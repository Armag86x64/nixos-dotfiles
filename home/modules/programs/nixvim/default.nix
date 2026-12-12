{ ... }: {
  imports = [
    ./ui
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
