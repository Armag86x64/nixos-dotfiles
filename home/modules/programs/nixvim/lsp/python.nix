{ ... }: {
  programs.nixvim.plugins.lsp = {
    enable = true;

    servers = {
      # Основной LSP для автодополнения, типов, автоимпортов и перехода к определениям
      basedpyright = {
        enable = true;
        settings = {
          basedpyright = {
            analysis = {
              # Автоматически подтягивать типы и импорты из установленных библиотек
              autoImportCompletions = true;
              autoSearchPaths = true;
              useLibraryCodeForTypes = true;

              # Уровень строгости проверки типов ("off" | "basic" | "standard" | "strict")
              # "basic" даёт минимум шума
              typeCheckingMode = "basic";
            };
          };
        };
      };

      # Быстрый линтер и форматтер на Rust (заменяет flake8, isort и black)
      ruff = {
        enable = true;
      };
    };
  };
}
