return {
	"hrsh7th/cmp-nvim-lsp",
	"hrsh7th/cmp-nvim-lua",

	"hrsh7th/cmp-nvim-lsp-signature-help",

	-- vsnip
	"hrsh7th/cmp-vsnip",
	"hrsh7th/vim-vsnip",

	{
		"hrsh7th/nvim-cmp",
		config = function() 
			local cmp = require("cmp")
			cmp.setup({
				snippet = {
					expand = function(args)
						vim.fn["vsnip#anonymous"](args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-Space>"] = cmp.mapping.complete(),
					['<CR>'] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "vsnip" },
					{ name = "buffer" },
					{ name = "nvim_lsp_signature_help" },
				}),
			})
		end
	}
}
