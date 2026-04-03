vim.pack.add({
    {
        src = 'https://github.com/saghen/blink.cmp',
        version = vim.version.range('1.*')
    }
})

require('blink.cmp').setup({
	completion = {
		-- NOTE: some LSPs may add auto brackets themselves anyway
		accept = { auto_brackets = { enabled = true } },
		menu = {
			border = 'single',
			draw = {
				gap = 2,
				columns = {
					{ 'kind_icon', 'label', 'label_description', gap = 1 },
					{ 'kind', 'source_name', gap = 1 },
				},
			},
		},
		documentation = { window = { border = 'single' } },
	},
	signature = { window = { border = 'single' } },
	keymap = { preset = 'default' },
	appearance = {
		use_nvim_cmp_as_default = true,
		nerd_font_variant = 'mono',
	},

	-- default list of enabled providers defined so that you can extend it
	-- elsewhere in your config, without redefining it, due to `opts_extend`
	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer', 'lazydev' },
		providers = {
			lazydev = {
				name = 'LazyDev',
				module = 'lazydev.integrations.blink',
				-- make lazydev completions top priority (see `:h blink.cmp`)
				score_offset = 100,
			},
		},
		-- default = { 'lsp', 'path', 'snippets', 'buffer' },
		-- optionally disable cmdline completions
		-- cmdline = {},
	},
})
