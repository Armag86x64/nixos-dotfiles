{ ... }: {
  programs.nixvim = {
    opts = {
      foldmethod     = "expr";
      foldexpr       = "v:lua.vim.treesitter.foldexpr()";
      foldlevel      = 99;
      foldlevelstart = 99; # Запоминаем свёрнутые блоки из прошлой сессии
      foldenable     = true;
      foldtext       = "";
      foldclose = "";

      # Выделяем 1 символ ширины слева для индикаторов сворачивания
      foldcolumn = "1";

      # Задаём символы для свёрнутых/развёрнутых блоков и убираем точки справа
      fillchars = {
        fold      = " "; # Убирает точки справа от свёрнутой строки
        foldclose = "▶"; # Символ перед свёрнутым блоком
        foldopen  = "▼"; # Символ перед развёрнутым блоком (можно поставить " " если не нужен)
        foldsep   = " "; # Убирает вертикальные палочки на внутренних строках блока
        foldinner = " "; # Убирает цифры справа, показывающие уровень вложенности
      };

      viewoptions = [ "folds" "cursor" ];
    };

    # Отвечает за восстановление свёрнутых блоков после перезахода в сессию
    autoCmd = [
      { event = "BufWinLeave"; pattern = "?*"; command = "silent! mkview"; }
      { event = "BufWinEnter"; pattern = "?*"; command = "silent! loadview"; }
    ];


    plugins.nvim-ufo = {
      enable = true;
      settings = {
        provider_selector.__raw = ''
          function(bufnr, filetype, buftype)
            return { "treesitter", "indent" }
          end
        '';
      };
    };

    extraConfigLuaPre = ''
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.wo.foldlevel = 99
    '';
  };
}
