{ pkgs, ... }:
{
  programs.nixvim = {
    extraPackages = with pkgs; [
      ripgrep
    ];

    plugins.telescope = {
      enable = true;
      extensions.fzf-native.enable = true;

      settings = {
        defaults = {
          sorting_strategy = "ascending";
          layout_config.horizontal.prompt_position = "top";
          mappings = {
            i = {
              "<M-j>" = "move_selection_next";
              "<M-k>" = "move_selection_previous";
              "<Esc>" = "close";
            };
          };
        };
        pickers = {
          find_files = {
            find_command = [ "rg" "--files" "--hidden" "--glob" "!**/.git/*" ];
          };
        };
      };
    };
  };
}
