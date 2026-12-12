{ ... }: {
  programs.nixvim = {
    plugins.indent-blankline = {
      enable = true;

      luaConfig.pre = ''
        local hooks = require("ibl.hooks")
        hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
          vim.api.nvim_set_hl(0, "MyIblIndent", { fg = "#262626", nocombine = true })
          vim.api.nvim_set_hl(0, "MyIblScope",  { fg = "#84FF8D", nocombine = true })
        end)
      '';

      settings = {
        indent = {
          char = "▏" ;
          highlight = [
            "MyIblIndent"
          ];
        };

        scope = {
          enabled = true;

          highlight = [
            "MyIblScope"
          ];
          show_start = false;
          show_end   = false;

          # Настройка отслеживания узлов Tree-sitter для Nix
          include = {
            node_type = {
              # Заставляем плагин реагировать только на реальные блоки кода и структуры данных
              nix = [ "attrset" "let_expression" "rec_attrset" "binding" ];
            };
          };

          exclude = {
            node_type = {
              # Запрещаем плагину считать весь файл одной большой областью видимости
              nix = [ "source_file" "root" ];
            };
          };
        };
        exclude = {
          filetypes = [
            "dashboard"
          ];
        };
      };
    };

    autoCmd = [
      {
        event = [ "BufReadPost" "BufNewFile" ];
        pattern = "*";
        command = "IBLEnable";
      }
    ];

    /*
    autoCmd = [
      {
        event = [ "ColorScheme" "VimEnter" ];
        callback.__raw = ''
          function()
            -- Цвета для indent-blankline (ibl)
            vim.api.nvim_set_hl(0, 'MyIblIndent', { fg = '#262626', nocombine = true })
            vim.api.nvim_set_hl(0, 'MyIblScope',  { fg = '#84FF8D', nocombine = true })

            -- Автоматически включаем IBL при открытии любого файла 
            vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
              pattern = "*",
              command = "IBLEnable",
            })
          end
        '';
      }
    ];
    */
  };
}
