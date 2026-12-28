return {
  'kevinhwang91/nvim-ufo',
  dependencies = { 'kevinhwang91/promise-async' },
  event = 'BufReadPost',
  keys = {
    {
      'zR',
      function()
        require('ufo').openAllFolds()
      end,
      desc = 'Open all folds',
    },
    {
      'zM',
      function()
        require('ufo').closeAllFolds()
      end,
      desc = 'Close all folds',
    },
  },
  init = function()
    -- Neovim fold settings (set before any file opens)
    vim.o.foldcolumn = '1' -- show fold column
    vim.o.foldenable = true -- enable folding
    vim.o.foldmethod = 'expr' -- use expr-based folding
    vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()' -- treesitter folds
    vim.o.foldlevel = 99 -- huge number: folds start open
    vim.o.foldlevelstart = 99 -- start with all folds open
  end,
  opts = {},
}
