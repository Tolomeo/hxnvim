package nvim.type.lsp;

/**
	Provider options for a {@link DocumentSymbolRequest}.
**/
@:structInit class DocumentSymbolOptions {
	/**
		
		A human-readable string that is shown when multiple outlines trees
		are shown for the same document.
		
	**/
	@:optional
	extern public var label : Null<String>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}