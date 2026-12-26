package nvim.type.vim.pack.lsp;

extern typedef Symbol = {
	var name : String;
	var kind : Float;
	var range : nvim.type.vim.pack.lsp.Range;
	var selectionRange : nvim.type.vim.pack.lsp.Range;
	@:optional
	var children : Null<lua.Table<Int, nvim.type.vim.pack.lsp.Symbol>>;
};