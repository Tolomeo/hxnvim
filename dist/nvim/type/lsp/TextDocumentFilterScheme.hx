package nvim.type.lsp;

/**
	A document filter where `scheme` is required field.
	
**/
@:structInit class TextDocumentFilterScheme {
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
	@:optional
	extern public var pattern : Null<nvim.type.lsp.GlobPattern>;

	/**
		
		A Uri {@link Uri.scheme scheme}, like `file` or `untitled`.
	**/
	extern public var scheme : String;

}