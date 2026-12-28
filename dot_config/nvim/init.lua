vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath) -- rtp = runtimepath

require("lazy").setup({
	{ import = "plugins" },
}, {
	performance = {
		rtp = {
			-- Built-in plugins I don't use (skipped at startup)
			disabled_plugins = {
				"gzip",
				"tarPlugin",
				"zipPlugin",
				"tohtml",
				"tutor",
				"netrwPlugin",
			},
		},
	},
})

require("config.filetypes")
require("config.abbreviations")
require("config.autocmds")
require("config.keymaps")
require("config.options")
require("config.lsp")
