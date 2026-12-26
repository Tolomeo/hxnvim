package nvim.type.lsp;

/**
	A special text edit with an additional change annotation.
	
**/
@:structInit class AnnotatedTextEdit {
	/**
		
		The actual identifier of the change annotation
	**/
	extern public var annotationId : nvim.type.lsp.ChangeAnnotationIdentifier;

	/**
		
		The string to be inserted. For delete operations use an
		empty string.
	**/
	extern public var newText : String;

	/**
		
		The range of the text document to be manipulated. To insert
		text into a document create a range where start === end.
	**/
	extern public var range : nvim.type.lsp.Range;

}