-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.cmd([[set colorcolumn=80]])

vim.cmd([[set guicursor=n-v-c-sm-i-ci:block,ve:ver25,r-cr-o:hor20]])

-- Use spaces as default over tabs
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Line numbers with relative numbering
vim.o.number = true
vim.o.relativenumber = true

-- provided by rust-analyzer.
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"

-- set system clipboard
vim.cmd([[set clipboard+=unnamedplus]])
