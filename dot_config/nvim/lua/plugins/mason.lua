return {
  'mason-org/mason-lspconfig.nvim',
  -- Load when a file is opened (not on the dashboard / empty nvim)
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    ensure_installed = { 'ts_ls', 'helm_ls' },
    automatic_enable = {
      -- stylua is only used as a formatter (conform.nvim runs it on save);
      -- don't also start it as a language server next to lua_ls
      exclude = { 'stylua' },
    },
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
    -- Teach lua_ls about Neovim: the `vim` global and its API docs.
    -- Works anywhere (incl. the chezmoi source dir, where .luarc.json
    -- is named dot_luarc.json and so isn't picked up).
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          runtime = { version = 'LuaJIT' },
          workspace = {
            checkThirdParty = false,
            library = { vim.env.VIMRUNTIME },
          },
        },
      },
    })
    require('mason-lspconfig').setup(opts)
  end,
  dependencies = {
    { 'mason-org/mason.nvim', cmd = 'Mason', opts = {} },
    'saghen/blink.cmp', -- set up first so servers get its capabilities
    'neovim/nvim-lspconfig',
  },
}
