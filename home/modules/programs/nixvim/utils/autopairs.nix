{ ... }: {
  programs.nixvim = {
    plugins.nvim-autopairs = { 
      enable = true;
      settings = {
        check_ts = true; # Использовать TreeSitter для анализа
        map_cr   = true; # Перенос строки с отступом при нажатии Enter?
        map_bs   = true;   # Удалять пару скобок по Backspace
      };
    };
  };
}
