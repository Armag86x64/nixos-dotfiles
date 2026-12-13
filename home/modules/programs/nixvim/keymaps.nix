{ ... }: {
  programs.nixvim = {
    globals.mapleader = " ";
    keymaps = [
      # --- Подсказки по использованию ---
      { key = "<Left>";   action = "<cmd>echoerr \"Use h!\"<CR>";   options.desc = "Use h!";  }
      { key = "<Right>";  action = "<cmd>echoerr \"Use l!\"<CR>";   options.desc = "Use l!";  }
      { key = "<Down>";   action = "<cmd>echoerr \"Use j!\"<CR>";   options.desc = "Use j!";  }
      { key = "<Up>";     action = "<cmd>echoerr \"Use k!\"<CR>";   options.desc = "Use k!";  }
      

      # --- Полезное для insert и normal-мода   ---
      { mode = "i";             key = "jj"; action = "<Esc>"; options.desc = "Switch to Normal-mode"; }
      { mode = "i";             key = "kk"; action = "<Esc>"; options.desc = "Switch to Normal-mode"; }
      { mode = "i";             key = "hh"; action = "<Esc>"; options.desc = "Switch to Normal-mode"; }
      { mode = "i";             key = "ll"; action = "<Esc>"; options.desc = "Switch to Normal-mode"; }
      { mode = ["i" "n" "v"];   key = ";;"; action = "<CR>";  options = { desc = "Enter alt"; remap = true; }; }

      
      # --- Вставка в insert-моде ---
      { mode = "i"; key = "pp";    action = "<C-r>+";  options.desc = "Paste in insert-mode"; }

      
      # --- Перемещение в начало строки ---
      { mode = "n"; key = "<M-i>"; action = "I";       options.desc = "Go to start of text and insert"; }
      { mode = "i"; key = "<M-i>"; action = "<Esc>I";  options.desc = "Go to start of text and insert"; }

      # --- Перемещение в конец строки ---
      { mode = "n"; key = "<M-a>"; action = "A";       options.desc = "Go to end of line and insert"; }
      { mode = "i"; key = "<M-a>"; action = "<Esc>$a"; options.desc = "Go to end of line and insert"; }


      # --- Сохранение и Выход ---
      {
        mode = [ "n" "i" "v" ];
        key = "<C-s>";
        action = "<cmd>stopinsert | w<CR>";
        options = { desc = "Save file and go to Normal mode"; silent = true; }; 
      }
      { 
        mode = "n";
        key = "<C-q>";
        action = "<cmd>q<CR>";
        options.desc = "Quit Vim";
      }


      # --- Перемещение по вкладкам ---
      # Переход по Alt + номер вкладки (1-9)
      { mode = "n"; key = "<Tab>"; action = "<cmd>tabn<CR>";     options.silent = true; }
      { mode = "n"; key = "<M-1>"; action = "<cmd>1tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-2>"; action = "<cmd>2tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-3>"; action = "<cmd>3tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-4>"; action = "<cmd>4tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-5>"; action = "<cmd>5tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-6>"; action = "<cmd>6tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-7>"; action = "<cmd>7tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-8>"; action = "<cmd>8tabnext<CR>"; options.silent = true; }
      { mode = "n"; key = "<M-9>"; action = "<cmd>9tabnext<CR>"; options.silent = true; }


      # --- Telescope ---
      { mode = "n"; key = "<leader>f"; action = "<cmd>Telescope current_buffer_fuzzy_find<CR>"; options.silent = true; }
      # { mode = "n"; key = "<M-9>"; action = "live_grep";                 options.silent = true; }
      # { mode = "n"; key = "<M-9>"; action = "find_files";                options.silent = true; }

      # --- Nerd Tree ---
      # Alt + w: переключиться с файла на проводник
      {
        mode = "n";
        key = "<M-w>";
        action.__raw = ''
          function()
            if vim.bo.filetype == "neo-tree" then
              vim.cmd("wincmd p")
            else
              vim.cmd("Neotree focus")
            end
          end
        '';
        options = {
          silent = true;
          desc = "Переключить фокус между проводником и файлом";
        };
      }
      # Alt + l: открыть или закрыть проводник
      {
        mode = "n";
        key = "<M-l>";
        action = "<cmd>Neotree toggle<CR>";
        options = {
          silent = true;
          desc = "Открыть/закрыть проводник";
        };
      }
    ];
  };
}
