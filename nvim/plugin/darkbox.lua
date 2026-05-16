vim.pack.add({
  { src = "https://github.com/timmypidashev/darkbox.nvim" },
})

require('darkbox').setup({
    contrast = 'classic'
})

vim.cmd.colorscheme('darkbox')
