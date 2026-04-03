return {
    cmd = { 'copilot-language-server', '--stdio' },
    root_markers = { '.git' },
    init_options = {
        editorInfo = { name = 'neovim', version = tostring(vim.version()) },
        editorPluginInfo = {
            name = 'neovim',
            version = tostring(vim.version())
        }
    }
}
