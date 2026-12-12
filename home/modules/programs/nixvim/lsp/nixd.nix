{ pkgs, ... }:
let
  # Укажите абсолютный путь к директории, где лежит ваш flake.nix
  flakePath = "/home/soundwave/nixos-dotfiles";
  flake = ''(builtins.getFlake "${flakePath}")'';

  # Замените <hostname> на имя вашей машины из nixosConfigurations (например, "nixos" или "laptop")
  hostname = "altair-laptop";
in
{
  programs.nixvim.plugins.lsp = {
    enable = true;

    servers.nixd = {
      enable = true;

      settings = {
        # 1. Автодополнение всех пакетов из inputs.nixpkgs вашего флейка (with pkgs; [ ... ])
        nixpkgs = {
          expr = "import ${flake}.inputs.nixpkgs { }";
        };

        # 2. Автодополнение и документация по всем декларативным опциям
        options = {
          # Опции NixOS (services.*, networking.*, boot.*, hardware.* и т.д.)
          nixos = {
            expr = "${flake}.nixosConfigurations.${hostname}.options";
          };

          # Опции Home Manager (если Home Manager подключён как модуль внутри NixOS)
          home-manager = {
            expr = "${flake}.nixosConfigurations.${hostname}.options.home-manager.users.type.getSubOptions [ ]";
          };

          # Если Home Manager у вас стоит отдельно (standalone), закомментируйте строку выше
          # и раскомментируйте эту:
          # home-manager = {
          #   expr = ''${flake}.homeConfigurations."soundwave@${hostname}".options'';
          # };

          # Опции NixVim (programs.nixvim.plugins.* — удобно при редактировании конфига редактора)
          nixvim = {
            expr = "${flake}.nixosConfigurations.${hostname}.options.home-manager.users.type.getSubOptions [ ].programs.nixvim";
          };
        };

        # 3. Встроенное форматирование через стандартный официальный форматтер (RFC 166)
        formatting = {
          command = [ "${pkgs.nixfmt-rfc-style}/bin/nixfmt" ];
        };
      };
    };
  };
}

