package nvim.type.lsp;

/**
	A notebook document filter where `pattern` is required field.
	
**/
@:structInit class NotebookDocumentFilterPattern {
	/**
		
		The type of the enclosing notebook.
	**/
	@:optional
	extern public var notebookType : Null<String>;

	/**
		
		A glob pattern.
	**/
	extern public var pattern : nvim.type.lsp.GlobPattern;

	/**
		
		A Uri {@link Uri.scheme scheme}, like `file` or `untitled`.
	**/
	@:optional
	extern public var scheme : Null<String>;

}