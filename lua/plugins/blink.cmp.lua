return {
	"saghen/blink.cmp",
	dependencies = { "saghen/blink.lib", "L3MON4D3/LuaSnip", "Kaiser-Yang/blink-cmp-dictionary" },
	version = "1.*",
	lazy = false,
	opts = {
		keymap = { preset = "super-tab" },
		completion = {
			keyword = { range = "full" },
			documentation = { auto_show = true, auto_show_delay_ms = 500 },
			ghost_text = { enabled = true },
		},
		snippets = {
			preset = "luasnip",
		},
		sources = {
			default = { "lsp", "path", "buffer", "dictionary", "snippets" },
			providers = {
				dictionary = {
					module = "blink-cmp-dictionary",
					name = "Dict",
					min_keyword_length = 1,
					opts = {
						dictionary_files = { vim.fn.expand("~/.config/nvim/dictionary/words.txt") },
					},
				},
			},
		},
		fuzzy = { implementation = "rust" },
	},
	opts_extend = { "sources.default" },
}
