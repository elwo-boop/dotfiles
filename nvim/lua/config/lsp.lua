vim.lsp.enable({ "clangd", "pyright", "lua_ls", "nixd" })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "grd", vim.lsp.buf.definition, opts)
    end,
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf)
        end
    end,
})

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
        source = true,
        header = "",
        prefix = "",
    },
})
