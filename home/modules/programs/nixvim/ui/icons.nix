{ ... }: {
  programs.nixvim = {
    plugins.web-devicons = {
      enable = true;
      settings = {
        default     = true;
        color_icons = true;
      };
    };
  };
}
