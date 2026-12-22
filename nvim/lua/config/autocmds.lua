vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('NativeTreesitterHighlight', { clear = true }),
    callback = function()
        pcall(vim.treesitter.start)
    end,
})
