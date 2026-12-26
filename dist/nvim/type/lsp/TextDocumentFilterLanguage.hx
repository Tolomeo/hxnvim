package nvim.type.lsp;

/**
	A document filter where `language` is required field.
	
**/
@:structInit class TextDocumentFilterLanguage {
	/**
		
		A language id, like `typescript`.
	**/
	extern public var language : String;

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
	@:optional
	extern public var scheme : Null<String>;

}