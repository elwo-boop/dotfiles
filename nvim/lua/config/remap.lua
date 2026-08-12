vim.g.mapleader = " "
vim.g.localmapleader = " "

-- project view
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

-- window nav
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- copy/paste to/from system clipboard
vim.keymap.set('v', '<leader>y', '"+y')
vim.keymap.set('v', '<leader>p', '"+p')

-- lsp
vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
