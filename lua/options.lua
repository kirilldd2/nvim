require "nvchad.options"

local opt = vim.opt

-- numeration

opt.nu = true
opt.relativenumber = true

-- Indenting
opt.expandtab = true
opt.shiftwidth = 4
opt.smartindent = true
opt.tabstop = 4
opt.softtabstop = 4

opt.wrap = false

opt.hlsearch = true
opt.incsearch = true

opt.scrolloff = 8

opt.termguicolors = true

opt.updatetime = 50

opt.colorcolumn = "100"
