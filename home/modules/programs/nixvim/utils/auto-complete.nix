{ ... }: {
  programs.nixvim = {
    plugins = { 
      blink-cmp = {
        enable = true;

        settings = {
          keymap = {
            preset = "default";

            # Принять выбранное поле
            "<CR>" = [ "accept" "fallback" ];

            # Навигация по меню (Ctrl+j / Ctrl+k — безопасно для режима вставки)
            "<C-j>" = [ "select_next" "fallback" ];
            "<C-k>" = [ "select_prev" "fallback" ];
            # Закрытие меню
            "<C-e>" = [ "hide" "fallback" ];
          };

          appearance = {
            use_nvim_cmp_as_default = true;
            nerd_font_variant = "mono";
          };

          # Автоматический показ документации рядом с подсказкой
          completion = {
            # Оформление самого выпадающего списка
            menu = {
              border = "rounded";
              draw = {
                gap = 2;
                columns = [
                  { __unkeyed-1 = "kind_icon"; }
                  { __unkeyed-1 = "label"; __unkeyed-2 = "label_description"; gap = 1; }
                  { __unkeyed-1 = "kind"; }
                ];
              };
            };

            documentation = {
              auto_show = true;
              auto_show_delay_ms = 200;
              window.border = "rounded";
            };
            # Автоподстановка скобок после функций (удобно для Rust и Python)
            accept.auto_brackets.enabled = true;
          };

          # Подсказка сигнатуры функции во время ввода аргументов
          signature = {
            enabled = true;
            window.border = "rounded";
          };

          # Источники подсказок
          sources.default = [
            "lsp"
            "path"
            "snippets"
            "buffer"
          ];
        };
      };

      friendly-snippets.enable = true;
    };
  };
}
