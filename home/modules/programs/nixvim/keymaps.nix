{ ... }: {
  programs.nixvim = {
    keymaps = [
      # --- Подсказки по использованию ---
      { key = "<Left>";   action = "<cmd>echoerr \"Use h!\"<CR>";   options.desc = "Use h!";  }
      { key = "<Right>";  action = "<cmd>echoerr \"Use l!\"<CR>";   options.desc = "Use l!";  }
      { key = "<Down>";   action = "<cmd>echoerr \"Use j!\"<CR>";   options.desc = "Use j!";  }
      { key = "<Up>";     action = "<cmd>echoerr \"Use k!\"<CR>";   options.desc = "Use k!";  }

      # --- Сохранение ---
      { 
        mode    = [ "n" "i" "v" ]; 
        key     = "<C-s>";
        action  = "<cmd>stopinsert | w<CR>";
        options = { desc = "Save file and go to Normal mode"; silent = true; };
      }
      
      # --- Полезное для insert и normal-мода   ---
      { mode = "i";             key = "jj"; action = "<Esc>"; options.desc = "Switch to Normal-mode"; }
      { mode = ["i" "n" "v"];   key = ";;"; action = "<CR>";  options.desc = "Enter alternative";     }
    ];
  };
}
