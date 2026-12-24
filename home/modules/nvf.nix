{ inputs, ... }:{
  imports = [
    inputs.nvf.homeModules.default
  ];

  programs.nvf = {
    enable = true;

    settings.vim = {
      autocomplete.nvim-cmp.enable = true;

      keymaps = [
        {
          key = "jj";
          mode = "i";
          silent = true;
          action = "<Esc>";
        }
      ];

      languages = {
        enableTreesitter = true;
        nix.enable = true;
      };

      lsp.enable = true;

      opts = {
        shiftwidth = 2;
        tabstop = 2;
      };

      statusline.lualine.enable = true;

      theme = {
        enable = true;
        name = "base16";
        transparent = true;
      };
    };
  };
}
