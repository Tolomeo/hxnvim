package nvim.type.lsp;

@:structInit class ClientFoldingRangeKindOptions {
	/**
		
		The folding range kind values the client supports. When this
		property exists the client also guarantees that it will
		handle values outside its set gracefully and falls back
		to a default value when unknown.
	**/
	@:optional
	extern public var valueSet : Null<lua.Table<Int, nvim.type.lsp.FoldingRangeKind>>;

}