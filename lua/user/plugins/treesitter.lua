return {
	"nvim-treesitter/nvim-treesitter",
	-- The installed `main` branch is a rewrite: it cannot be lazy-loaded and the
	-- old `require("nvim-treesitter.configs")` API does not exist anymore.
	lazy = false,
	build = ":TSUpdate",
	config = function()
		-- Parsers and queries are installed into this directory
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		-- Install these languages automatically
		require("nvim-treesitter").install({
			"lua",
			"python",
			"javascript",
			"html",
			"css",
			"markdown",
			"bash",
			"vim",
			"vimdoc",
			"typescript",
			"tsx", -- needed by nvim-ts-autotag in .tsx/.jsx files
		})

		-- Highlighting is built into Neovim, but only lua/markdown/help/query ship a
		-- runtime ftplugin that calls vim.treesitter.start(), so start it ourselves
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("user_ts_highlight", { clear = true }),
			pattern = {
				"python",
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
				"html",
				"css",
				"sh",
				"bash",
			},
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
