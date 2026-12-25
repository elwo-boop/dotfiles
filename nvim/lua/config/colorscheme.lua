vim.cmd.colorscheme("retrobox")

vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#000000" })

vim.api.nvim_set_hl(0, "StatusLine",   { bg = "#000000", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "#000000", fg = "#555555" })

vim.api.nvim_set_hl(0, "Pmenu", { bg = "#000000" })
vim.api.nvim_set_hl(0, "PmenuBorder", { fg = "#ffffff", bg = "#000000" })
vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#222222", bold = true })

vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "#000000", fg = "#000000" })
vim.api.nvim_set_hl(0, "SignColumn",  { bg = "#000000" })
vim.api.nvim_set_hl(0, "LineNr",      { bg = "#000000", fg = "#555555" })
