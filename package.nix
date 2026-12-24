{
  git,
  lib,
  neovim-unwrapped,
  ripgrep,
  vimPlugins,
  wrapNeovim,
}:

let
  # Command-line tools that the plugins and the configuration run.
  tools = [
    git
    ripgrep
  ];

in
wrapNeovim neovim-unwrapped {
  viAlias = true;
  vimAlias = true;

  configure = {
    customRC = ''
      lua << EOF
      vim.opt.runtimepath:prepend("${./nvim}")
      require("config")
      EOF
    '';

    packages.plugins.start = with vimPlugins; [
      alpha-nvim
      bufferline-nvim
      gitsigns-nvim
      gruvbox-material
      hop-nvim
      lualine-nvim
      nvim-tree-lua
      nvim-treesitter.withAllGrammars
      nvim-treesitter-context
      nvim-web-devicons
      telescope-nvim
      vim-asterisk
      vim-surround
      which-key-nvim
    ];
  };

  extraMakeWrapperArgs = ''--suffix PATH : "${lib.makeBinPath tools}"'';
}
