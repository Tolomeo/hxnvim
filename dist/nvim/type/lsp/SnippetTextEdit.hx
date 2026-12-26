package nvim.type.lsp;

/**
	An interactive text edit.
	
**/
@:structInit class SnippetTextEdit {
	/**
		
		The actual identifier of the snippet edit.
	**/
	@:optional
	extern public var annotationId : Null<nvim.type.lsp.ChangeAnnotationIdentifier>;

	/**
		
		The range of the text document to be manipulated.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The snippet to be inserted.
	**/
	extern public var snippet : nvim.type.lsp.StringValue;

}