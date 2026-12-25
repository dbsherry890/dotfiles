return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main', -- 'master' is frozen; 'main' is the actively maintained rewrite (needs Neovim 0.12+)
  lazy = false, -- this plugin doesn't support lazy-loading
  build = ':TSUpdate',
  config = function()
    local ensure_installed = { 'python', 'javascript', 'go', 'bash', 'sql', 'markdown', 'markdown_inline' }
    require('nvim-treesitter').install(ensure_installed)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = ensure_installed,
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

        local opts = { buffer = true }
        vim.keymap.set({ 'n', 'x' }, '<C-space>', function()
          vim.treesitter.select('parent', vim.v.count1)
        end, opts)
        vim.keymap.set('x', '<bs>', function()
          vim.treesitter.select('child', vim.v.count1)
        end, opts)
      end,
    })
  end,
}
