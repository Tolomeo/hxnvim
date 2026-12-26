package nvim.type.vim.lsp.completion;

/**
	 @inlinedoc
**/
@:structInit class BufferOpts {
	/**
		(default: false) When true, completion triggers automatically based on the server's `triggerCharacters`.
	**/
	@:optional
	extern public var autotrigger : Null<Bool>;

	/**
		Comparator for sorting merged completion items from all servers.
	**/
	@:optional
	extern public var cmp : Null<(a:lua.Table.AnyTable, b:lua.Table.AnyTable) -> Bool>;

	/**
		Transforms an LSP CompletionItem to |complete-items|.
	**/
	@:optional
	extern public var convert : Null<(item:nvim.type.lsp.CompletionItem) -> lua.Table.AnyTable>;

}