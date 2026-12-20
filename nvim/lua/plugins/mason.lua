return {
  'mason-org/mason-lspconfig.nvim',
  opts = {
    ensure_installed = { 'ts_ls' },
    automatic_enable = true,
  },
  config = function(_, opts)
    -- mason-lspconfig v2 enables servers via vim.lsp.enable, so overrides go through vim.lsp.config
    vim.lsp.config('gopls', {
      settings = {
        gopls = {
          hoverKind = 'FullDocumentation',
        },
      },
    })
    require('mason-lspconfig').setup(opts)
  end,
  dependencies = {
    { 'mason-org/mason.nvim', opts = {} },
    'neovim/nvim-lspconfig',
  },
}
