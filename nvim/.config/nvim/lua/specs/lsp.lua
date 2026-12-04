---@type lze.Spec
return {
	{
		"mason.nvim",
		priority = 90,
		after = function()
			require("mason").setup()
		end,
	},
	{ "nvim-lspconfig" },
	{ "rustaceanvim" },
	{
		"flutter-tools.nvim",
		lazy = false,
		after = function()
			require("flutter-tools").setup({})
		end,
	},
}
