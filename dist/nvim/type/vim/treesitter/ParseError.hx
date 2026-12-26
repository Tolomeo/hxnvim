package nvim.type.vim.treesitter;

extern typedef ParseError = {
	var msg : String;
	var range : nvim.type.Range4;
};