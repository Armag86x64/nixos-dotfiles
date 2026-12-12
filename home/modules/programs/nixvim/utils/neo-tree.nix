{ ... }:
{
  programs.nixvim = {
    plugins.neo-tree = {
      enable = true;
      settings = {
        close_if_last_window = true;
        window = {
          position = "left";
          width = 32;
          mappings = {
            "<space>" = "none";
            "l" = "open";
            "h" = "close_node";
            "<cr>" = "open";
          };
        };
        filesystem = {
          follow_current_file.enabled = true;
          hijack_netrw_behavior = "open_default";
          use_libuv_file_watcher = true;
        };
      };
    };
  };
}
