package nvim.type.vim.lsp;

/**
	 @nodoc
**/
@:structInit class Config {
	extern private var _configs : lua.Table<String, nvim.type.vim.lsp.Config>;

	@:optional
	extern public var string : Null<nvim.type.vim.lsp.Config>;

}