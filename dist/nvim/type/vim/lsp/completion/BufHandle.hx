package nvim.type.vim.lsp.completion;

/**
	 @nodoc
**/
@:structInit class BufHandle {
	extern public var clients : lua.Table<Int, nvim.type.vim.lsp.Client>;

	@:optional
	extern public var convert : Null<(item:nvim.type.lsp.CompletionItem) -> lua.Table.AnyTable>;

	extern public var triggers : lua.Table<String, lua.Table<Int, nvim.type.vim.lsp.Client>>;

}