package nvim.type.lsp;

/**
	A document filter where `pattern` is required field.
	
**/
@:structInit class TextDocumentFilterPattern {
	/**
		
		A language id, like `typescript`.
	**/
	@:optional
	extern public var language : Null<String>;

	/**
		
		A glob pattern, like **\/*.{ts,js}. See TextDocumentFilter for examples.
		
		relative patterns depends on the client capability
		`textDocuments.filters.relativePatternSupport`.
	**/
	extern public var pattern : nvim.type.lsp.GlobPattern;

	/**
		
		A Uri {@link Uri.scheme scheme}, like `file` or `untitled`.
	**/
	@:optional
	extern public var scheme : Null<String>;

}