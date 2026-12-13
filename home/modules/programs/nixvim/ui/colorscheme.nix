{ stable, ... }: {
  programs.nixvim = {
    # https://github.com/slugbyte/lackluster.nvim
    extraPlugins = [
      (stable.vimUtils.buildVimPlugin {
        name = "lackluster.nvim";
        src  = stable.fetchFromGitHub {
          owner = "slugbyte";
          repo  = "lackluster.nvim";
          rev   = "main";
          hash  = "sha256-OxeY+0Q07zD6FHa0BRhz/1k4HyJeB8/j+vrzXVSbe/4=";
        };
      })
    ];

    colorscheme = "lackluster"; 

    extraConfigLua = ''
      -- Оператор = и bool-значения
      vim.api.nvim_set_hl(0, "@operator", { fg = "#1bfd9c" })
      vim.api.nvim_set_hl(0, "Operator",  { fg = "#1bfd9c" })
      vim.api.nvim_set_hl(0, "@boolean",  { fg = "#1bfd9c" })
      vim.api.nvim_set_hl(0, "Boolean",   { fg = "#1bfd9c" })

      -- Перекрашиваем измененные git-папки и файлы в neo-tree
      vim.api.nvim_set_hl(0, 'NeoTreeGitModified',     { fg = '#1bfd9c' })
      vim.api.nvim_set_hl(0, 'NeoTreeGitUntracked',    { fg = '#1bfd9c' })
      vim.api.nvim_set_hl(0, 'NeoTreeGitAdded',        { fg = '#1bfd9c' })
      vim.api.nvim_set_hl(0, 'GitSignsChange',         { fg = '#1bfd9c' })
    '';
  };
}

/* 
    # https://github.com/marko-cerovac/material.nvim
    extraPlugins = [
      (stable.vimUtils.buildVimPlugin {
        name = "material.nvim";
        src  = stable.fetchFromGitHub {
          owner = "marko-cerovac";
          repo  = "material.nvim";
          rev   = "main";
          hash  = "sha256-rix4puBEf1hKqPDHaliehemXCaeDI6rwMAWLm0E038Q=";
        };
      })
    ];

    colorscheme = "material";

    extraConfigLua = ''
      require('material.functions').change_style("deep ocean")
    '';
*/
