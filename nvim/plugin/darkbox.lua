vim.pack.add({
    { src = "https://github.com/timmypidashev/darkbox.nvim" },
})

require("darkbox").setup({
    contrast = "classic",
    overrides = {
        Pmenu = { bg = "#101010", fg = "#ebdbb2" },
        PmenuSel = { bg = "#202020", fg = "#fbf1c7", bold = true },
        PmenuSbar = { bg = "#101010" },
        PmenuThumb = { bg = "#32302f" },
        NormalFloat = { bg = "#101010", fg = "#ebdbb2" },
    },
})

vim.cmd.colorscheme("darkbox")
