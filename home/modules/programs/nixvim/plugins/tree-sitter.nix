{ unstable, ... }: {
  /* TODO!
  * Tree-sitter делает редактирование кода быстрее и умнее: 
  * он подсвечивает синтаксис с учётом контекста, добавляет 
  * структурные текстовые объекты для мгновенного выделения 
  * и удаления блоков, а также улучшает автоотступы, сворачивание кода и работу плагинов.
  */

  # Настройка сворачивания блоков
  programs.nixvim = {
    opts = {
      foldmethod     = "expr";
      foldexpr       = "v:lua.vim.treesitter.foldexpr()";
      foldlevelstart = 99; # Запоминаем свёртыне блоки из прошлой сессии
      foldtext       = "";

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
  };

  programs.nixvim.plugins = {
    treesitter = {
      enable = true;

      # Подсветка, умные отступы и сворачивание блоков
      settings = {
        highlight.enable = true;
        indent.enable = true;
      };

      # Подсветка Lua и Bash внутри многострочных строк в ваших .nix файлах
      nixvimInjections = true;

      # Языковые парсеры
      grammarPackages = with unstable.vimPlugins.nvim-treesitter.builtGrammars; [
        rust
        nix
        bash
        lua
        python
        toml
        yaml
        json
        markdown
        markdown_inline # Для подсветки кода внутри doc-комментариев
        vimdoc          # Для справки Neovim (:help)
        regex           # Для подсветки регулярных выражений внутри строк
        comment         # Для подсветки TODO, FIXME, NOTE в комментариях
      ];
    };
  };
}

/*
* za — свернуть блок под курсором, если он открыт, или развернуть, если он свёрнут
* zM — свернуть вообще все блоки в файле
* zR — развернуть обратно всё, что было свёрнуто.
*/
