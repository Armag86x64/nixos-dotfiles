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
          expr = "import ${flake}.inputs.stable { }";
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
        };

        # 3. Встроенное форматирование через стандартный официальный форматтер (RFC 166)
        formatting = {
          command = [ "${pkgs.nixfmt}/bin/nixfmt" ];
        };
      };
    };
  };
}

