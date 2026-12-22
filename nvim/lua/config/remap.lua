vim.g.mapleader = " "
vim.g.localmapleader = " "

-- project view
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

-- copy/paste to/from system clipboard
vim.keymap.set('v', '<leader>y', '"+y')
vim.keymap.set('v', '<leader>p', '"+p')

-- diagnostic
vim.keymap.set("n", "grf", vim.diagnostic.open_float)
