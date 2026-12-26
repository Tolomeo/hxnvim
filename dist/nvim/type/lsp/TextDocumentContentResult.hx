package nvim.type.lsp;

/**
	Result of the `workspace/textDocumentContent` request.
	
**/
@:structInit class TextDocumentContentResult {
	/**
		
		The text content of the text document. Please note, that the content of
		any subsequent open notifications for the text document might differ
		from the returned content due to whitespace and line ending
		normalizations done on the client
	**/
	extern public var text : String;

}