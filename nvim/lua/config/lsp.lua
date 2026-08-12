vim.diagnostic.config({
    virtual_text = {
        spacing = 4,
        prefix = "●",
        severity = { min = vim.diagnostic.severity.WARN },
    },

    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "✘",
            [vim.diagnostic.severity.WARN]  = "▲",
            [vim.diagnostic.severity.HINT]  = "⚑",
            [vim.diagnostic.severity.INFO]  = "»",
        },
    },

    underline = true,
    update_in_insert = false,
    severity_sort = true,

    float = {
        focused = false,
        focusable = false,
        style = 'minimal',
        border = 'single',
        source = true,    -- shows the server name (e.g., "clangd" or "lua_ls")
        header = "",
        prefix = "",
    },
})

vim.cmd('set completeopt+=noselect')
