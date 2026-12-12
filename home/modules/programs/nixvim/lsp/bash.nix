{ pkgs, ... }:
{
  programs.nixvim = {
    extraPackages = with pkgs; [
      shellcheck
      shfmt
    ];

    plugins.lsp = {
      enable = true;

      servers.bashls = {
        enable = true;
        settings = {
          bashIde = {
            # Шаблон файлов, которые будет анализировать сервер
            globPattern = "*@(.sh|.inc|.bash|.command)";

            # Автоматически подтягивать переменные и функции из подключённых через source файлов
            includeAllWorkspaceSymbols = true;

            # Передача флагов для shfmt (например, отступ в 2 пробела и выравнивание switch-case)
            shfmt = {
              binaryNextLine = true;
              caseIndent = true;
              spaceRedirects = true;
            };
          };
        };
      };
    };
  };
}
