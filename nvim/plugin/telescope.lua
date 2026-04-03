vim.pack.add({
    { src = 'https://github.com/nvim-lua/plenary.nvim' },
    { src = 'https://github.com/nvim-telescope/telescope.nvim' },
    { src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
})

-- telescope
local telescope_builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', telescope_builtin.find_files, { desc = 'telescope find files' })
vim.keymap.set('n', '<leader>fg', telescope_builtin.git_files, { desc = 'telescope find git files' })
vim.keymap.set('n', '<leader>fb', telescope_builtin.buffers, { desc = 'telescope buffers' })
