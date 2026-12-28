package nvim.type.vim.diagnostic;

@:structInit class Handler {
	extern public var hide : Null<(namespace:Int, bufnr:Int) -> Dynamic>;

	extern public var show : Null<(namespace:Int, bufnr:Int, diagnostics:lua.Table<Int, nvim.type.vim.Diagnostic>, ?opts:nvim.type.vim.diagnostic.OptsResolved) -> Dynamic>;

}