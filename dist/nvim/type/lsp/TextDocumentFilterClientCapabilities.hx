package nvim.type.lsp;

@:structInit class TextDocumentFilterClientCapabilities {
	/**
		
		The client supports Relative Patterns.
		
	**/
	@:optional
	extern public var relativePatternSupport : Null<Bool>;

}