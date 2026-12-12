{ stable, ... }: {
  programs.nixvim = {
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
  };
}
