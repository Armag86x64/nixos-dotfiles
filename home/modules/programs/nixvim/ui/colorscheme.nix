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
