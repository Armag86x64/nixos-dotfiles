{ ... }: {
  programs.nixvim = {
    plugins.rainbow-delimiters = {
      enable = true;
      settings = {
        # Список и порядок цветов: Red -> Green
        highlight = [
          "RainbowDelimiterRed"
          "RainbowDelimiterYellow"
          "RainbowDelimiterBlue"
          "RainbowDelimiterOrange"
          "RainbowDelimiterGreen"
        ];
      };
    };

    autoCmd = [
      {
        event = [ "ColorScheme" "VimEnter" ];
        callback.__raw = ''
          function()
            -- Обязательно: без этого плагин не будет нормально работать (ColorScheme перекрашивает)
            vim.api.nvim_set_hl(0, "RainbowDelimiterRed",    { fg = "#FFFFFF", bold = true })
            vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", { fg = "#C8D0CC" })
            vim.api.nvim_set_hl(0, "RainbowDelimiterBlue",   { fg = "#92A89C" })
            vim.api.nvim_set_hl(0, "RainbowDelimiterOrange", { fg = "#639A7E" })
            vim.api.nvim_set_hl(0, "RainbowDelimiterGreen",  { fg = "#39C57E" })

          -- Цвета для indent-blankline (ibl)
          vim.api.nvim_set_hl(0, 'IblIndent', { fg = '#262626', nocombine = true })
          vim.api.nvim_set_hl(0, 'IblScope',  { fg = '#4ddb9e', nocombine = true })
          end
        '';
      }
    ];
  };
}
