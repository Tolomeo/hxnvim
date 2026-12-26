package nvim.type.lsp;

/**
	A notebook document filter where `notebookType` is required field.
	
**/
@:structInit class NotebookDocumentFilterNotebookType {
	/**
		
		The type of the enclosing notebook.
	**/
	extern public var notebookType : String;

	/**
		
		A glob pattern.
	**/
	@:optional
	extern public var pattern : Null<nvim.type.lsp.GlobPattern>;

	/**
		
		A Uri {@link Uri.scheme scheme}, like `file` or `untitled`.
	**/
	@:optional
	extern public var scheme : Null<String>;

}