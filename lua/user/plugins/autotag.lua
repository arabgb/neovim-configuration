-- Auto close and auto rename html/xml/jsx tags using treesitter.
-- Needs a parser for the filetype (html, tsx, ...), installed in treesitter.lua
return {
	"windwp/nvim-ts-autotag",
	event = { "BufReadPre", "BufNewFile" },
	opts = {}, -- defaults: enable_close = true, enable_rename = true
}
