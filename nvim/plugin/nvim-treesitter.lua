local vim = vim

vim.pack.add({
	{
		src = 'https://github.com/nvim-treesitter/nvim-treesitter',
		version = 'main',
	},
})

local languages = {
    'c',
    'cpp',
    'lua',
    'python',
    'kotlin',
    'javascript',
    'typescript',
    'html',
    'css',
    'json',
    'yaml',
    'markdown',
    'bash',
    'rust',
    'java',
    'go',
}

local ts = require('nvim-treesitter')

ts.install(languages)
ts.update('all')

vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        local filetype = args.match
        local lang = vim.treesitter.language.get_lang(filetype)
        if vim.treesitter.language.add(lang) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            vim.treesitter.start()
        end
    end,
})

vim.api.nvim_create_autocmd('PackChanged', {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'nvim-treesitter' and kind == 'update' then
			if not ev.data.active then
				vim.cmd.packadd('nvim-treesitter')
			end
			vim.cmd('TSUpdate')
		end
	end,
})

vim.api.nvim_create_autocmd('PackChanged', {
	callback = function()
		ts.update()
	end,
})
