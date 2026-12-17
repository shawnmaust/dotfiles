-- Minimal nvim for quick terminal edits and commit messages
local o = vim.opt

o.number = true
o.mouse = "a"
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.undofile = true                 -- nvim stores undo/swap under ~/.local/state/nvim
o.clipboard = "unnamedplus"       -- yank/paste via macOS clipboard
o.termguicolors = true

vim.cmd.colorscheme("habamax")

-- Strip trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
  command = [[%s/\s\+$//e]],
})

-- Commit messages: rulers at 50/72, wrap body at 72, spellcheck
vim.api.nvim_create_autocmd("FileType", {
  pattern = "gitcommit",
  callback = function()
    vim.opt_local.colorcolumn = "50,72"
    vim.opt_local.textwidth = 72
    vim.opt_local.spell = true
  end,
})
