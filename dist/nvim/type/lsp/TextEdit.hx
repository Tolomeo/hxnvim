package nvim.type.lsp;

/**
	A text edit applicable to a text document.
**/
@:structInit class TextEdit {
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