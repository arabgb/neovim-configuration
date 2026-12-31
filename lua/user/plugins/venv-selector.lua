-- Pick a python virtualenv per project; it restarts the python LSP with the
-- chosen interpreter and sets VIRTUAL_ENV for terminals started from Neovim.
-- Requires `fd` (installed with :MasonInstall fd).
return {
	"linux-cultist/venv-selector.nvim",
	dependencies = { "nvim-telescope/telescope.nvim" },
	ft = "python",
	cmd = "VenvSelect",
	keys = { { "<leader>v", "<cmd>VenvSelect<cr>", desc = "Select Python venv" } },
	opts = {},
}
