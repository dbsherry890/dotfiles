return {
  'nvim-telescope/telescope.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  cmd = 'Telescope',
  keys = function()
    local b = function(name, o)
      return function()
        require('telescope.builtin')[name](o)
      end
    end
    return {
      { '<leader>sh', b 'help_tags', desc = '[S]earch [H]elp' },
      { '<leader>sk', b 'keymaps', desc = '[S]earch [K]eymaps' },
      { '<leader>sf', b 'find_files', desc = '[S]earch [F]iles' },
      {
        '<leader>sF',
        b('find_files', { hidden = true, no_ignore = true }),
        desc = '[S]earch all [F]iles (incl. gitignored)',
      },
      { '<leader>ss', b 'builtin', desc = '[S]earch [S]elect Telescope' },
      { '<leader>sw', b 'grep_string', desc = '[S]earch current [W]ord' },
      { '<leader>sg', b 'live_grep', desc = '[S]earch by [G]rep' },
      { '<leader>sd', b 'diagnostics', desc = '[S]earch [D]iagnostics' },
      { '<leader>sr', b 'resume', desc = '[S]earch [R]esume' },
      { '<leader>s.', b 'oldfiles', desc = '[S]earch Recent Files ("." for repeat)' },
      { '<leader><leader>', b 'buffers', desc = '[ ] Find existing buffers' },
      {
        '<leader>/',
        function()
          require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 14, previewer = false })
        end,
        desc = '[/] Fuzzily search in current buffer',
      },
      {
        '<leader>s/',
        b('live_grep', { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }),
        desc = '[S]earch [/] in Open Files',
      },
      {
        '<leader>sn',
        b('find_files', { cwd = vim.fn.stdpath 'config' }),
        desc = '[S]earch [N]eovim files',
      },
    }
  end,
  opts = function()
    local actions = require 'telescope.actions'
    return {
      defaults = {
        prompt_prefix = '>> ',
        selection_caret = '$ ',
        path_display = { 'smart' },
        mappings = {
          i = {
            ['<C-u>'] = actions.preview_scrolling_up,
            ['<C-d>'] = actions.preview_scrolling_down,
            ['<C-p>'] = actions.move_selection_previous,
            ['<C-n>'] = actions.move_selection_next,
            ['<C-j>'] = actions.move_selection_next,
            ['<C-k>'] = actions.move_selection_previous,
            ['<C-c>'] = actions.close,
            ['<CR>'] = actions.select_default,
            ['<C-y>'] = actions.select_tab,
          },
        },
      },
      pickers = {
        find_files = {
          hidden = true,
          file_ignore_patterns = { '^%.git/' },
        },
        planets = {
          show_pluto = true,
          show_moon = true,
        },
      },
      extensions = {
        media_files = {
          filetypes = { 'png', 'webp', 'jpg', 'jpeg' },
          find_cmd = 'rg',
        },
      },
    }
  end,
}
