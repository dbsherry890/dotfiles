-- Render the markdown buffer exactly as GitHub does (via `gh api markdown`,
-- mode=gfm) into an HTML page and open it in the browser. Sends the buffer only
-- when you press <leader>mp, never on save. Needs: gh (logged in), and github-markdown.css in
-- stdpath('config')/assets.
-- No plugin download: works behind a firewall that allows api.github.com.
local out_dir = vim.fn.expand '~/.cache/md-preview'
local asset_dir = vim.fn.stdpath 'config' .. '/assets'
local css_file = asset_dir .. '/github-markdown.css'

local function render(buf)
  local text = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), '\n')
  local res = vim.system({ 'gh', 'api', 'markdown', '-f', 'mode=gfm', '-f', 'text=' .. text }, { text = true }):wait()
  if res.code ~= 0 then
    vim.notify('gh api markdown failed: ' .. (res.stderr or ''), vim.log.levels.ERROR)
    return false
  end
  local css = ''
  local f = io.open(css_file, 'r')
  if f then
    css = f:read '*a'
    f:close()
  end
  local html = table.concat({
    '<!doctype html><html><head><meta charset="utf-8">',
    '<meta name="color-scheme" content="light dark">',
    '<style>' .. css .. '</style>',
    '<style>body{margin:0;padding:2rem}.markdown-body{box-sizing:border-box;max-width:980px;margin:0 auto}</style>',
    '</head><body><article class="markdown-body">',
    res.stdout,
    '</article></body></html>',
  }, '\n')
  vim.fn.mkdir(out_dir, 'p')
  local o = assert(io.open(out_dir .. '/preview.html', 'w'))
  o:write(html)
  o:close()
  return true
end

local function open_browser()
  local path = out_dir .. '/preview.html'
  if vim.fn.executable 'wslpath' == 1 then
    -- explorer.exe may ignore the Windows default (e.g. Edge forced by policy), so
    -- ask Windows to start Chrome by name (resolved via App Paths), else fall back.
    local url = 'file:' .. vim.trim(vim.fn.system { 'wslpath', '-m', path })
    vim.fn.jobstart({ 'cmd.exe', '/c', 'start', 'chrome', url }, {
      cwd = '/mnt/c',
      on_exit = function(_, code)
        if code ~= 0 then
          vim.fn.jobstart({ 'explorer.exe', url }, { detach = true })
        end
      end,
    })
  else
    vim.ui.open(path)
  end
end

local function preview()
  if render(vim.api.nvim_get_current_buf()) then
    open_browser()
  end
end

return {
  dir = asset_dir,
  name = 'md-github-preview',
  lazy = false,
  config = function()
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'markdown',
      callback = function(ev)
        vim.keymap.set('n', '<leader>mp', preview,
          { buffer = ev.buf, desc = 'GitHub-style Markdown Preview (sends buffer to GitHub)' })
      end,
    })
  end,
}
