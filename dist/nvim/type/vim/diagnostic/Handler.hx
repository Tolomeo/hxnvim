package nvim.type.vim.diagnostic;

@:structInit class Handler {
	@:optional
	extern public var hide : Null<(namespace:Int, bufnr:Int) -> Dynamic>;

	@:optional
	extern public var show : Null<(namespace:Int, bufnr:Int, diagnostics:lua.Table<Int, nvim.type.vim.Diagnostic>, ?opts:nvim.type.vim.diagnostic.OptsResolved) -> Dynamic>;

}