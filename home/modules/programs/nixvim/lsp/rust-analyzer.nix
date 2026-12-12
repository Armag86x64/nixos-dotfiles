{ ... }: {
  programs.nixvim.plugins.lsp = {
    enable = true;

    servers.rust_analyzer = {
      enable = true;
      installCargo = false;
      installRustc = false;

      settings = {
        # Автодополнение и импорт функций из сторонних крейтов
        completion = {
          autoimport.enable = true;
          autoself.enable   = true;
          callable.snippets = "fill_arguments";
        };

        # Подгрузка крейтов без cargo build
        cargo = {
          allFeatures          = true;
          loadOutDirsFromCheck = false;
        };
        procMacro.enable = false;

        # Отключение диагностики
        checkOnSave = false;
        diagnostics = {
          enable = false;
          experimental.enable = false;
        };

        # Файлы, не входящие в индексацию
        files.excludeDirs = [
          ".git"
          ".direnv"
          "target"
          "node_modules"
        ];
      };
    };
  };
}
